#!/usr/bin/env python3
"""Publishes the databases for the servers that use SQLite, which download them by themselves.

    publish_sqlite.py <expansion> <folder with the .sqlite files> <folder of the core> <output folder> [--upload]

    publish_sqlite.py tbc sql mangos-tbc out            makes the files
    publish_sqlite.py tbc sql mangos-tbc out --upload   and puts them in the release "sqlite" of this repository

For each database, two files: <name>-<schema>.zip and <name>-<schema>.txt, tbc-world-s2496_01_mangos_mask_widen.zip for example. The
schema is the version of the tables: a server takes the one that it needs, and no other. When it changes, new files are added, and those
that were there are not touched any more: older servers still use them. Never delete them.

The characters, the accounts and the logs are published empty. A server that has older ones makes new ones, and copies everything by the
names of the columns. What it cannot guess is read here in sql/updates of the core: what was renamed or dropped. An update that changes the
rows themselves (UPDATE, INSERT...) cannot be told that way: nothing is published for it, and the build says so.
"""

import datetime
import hashlib
import os
import re
import shutil
import sqlite3
import subprocess
import sys
import tempfile
import zipfile

RELEASE = "sqlite"

# name, file, table of the version, folder of sql/updates (None: its rows are not kept, it is replaced as a whole)
DATABASES = [
    ("world", "mangos", "db_version", None),
    ("characters", "characters", "character_db_version", "characters"),
    ("realmd", "realmd", "realmd_db_version", "realmd"),
    ("logs", "logs", "logs_db_version", "logs"),
]

# The versions from which a database of SQLite can be updated: an update before them changed the rows
OLDEST = {
    "classic-characters": "z2765_01_characters_item_instance_data_drop",
    "classic-realmd": "z2778_01_realmd_anticheat",
    "classic-logs": "z2778_01_logs_anticheat",
    "tbc-characters": "s2420_01_characters_item_instance_data_drop",
    "tbc-realmd": "s2433_01_realmd_anticheat",
    "tbc-logs": "s2325_01_logs",
    "wotlk-characters": "14025_00_characters_item_instance_data_drop",
    "wotlk-realmd": "14039_01_realmd_anticheat",
    "wotlk-logs": "14039_01_logs_anticheat",
}

NAME = r"[`\"]?(\w+)[`\"]?"


def gh(*arguments, **options):
    return subprocess.run(["gh", *arguments], capture_output=True, text=True, **options)


def fields(text):
    return dict(line.split(" = ", 1) for line in text.splitlines() if " = " in line)


def sha256(path):
    digest = hashlib.sha256()
    with open(path, "rb") as file:
        while part := file.read(1 << 20):
            digest.update(part)
    return digest.hexdigest()


def split(text, separator):
    """The parts of some SQL, without its comments; a separator inside a text or parentheses does not count."""
    parts, part, depth = [], "", 0
    for token in re.findall(r"'(?:[^'\\]|\\.|'')*'|\"[^\"]*\"|`[^`]*`|--[^\n]*|#[^\n]*|/\*.*?\*/|.", text, re.S):
        if token.startswith(("--", "#", "/*")):
            continue
        depth += (token == "(") - (token == ")")
        if token == separator and depth == 0:
            parts.append(part.strip())
            part = ""
        else:
            part += token
    return [part for part in [*parts, part.strip()] if part]


def steps_of(statement):
    """What a copy by the names of the columns cannot guess, as (action, table, name, new name). None: it changes the rows."""
    def match(pattern, text):
        return re.match(pattern + r"\s*$", text, re.I | re.S)

    if re.match(r"(CREATE\s+(TABLE|(UNIQUE\s+)?INDEX)|DROP\s+INDEX|SET|LOCK|UNLOCK)\b", statement, re.I):
        return []
    if found := match(r"DROP\s+TABLE\s+(?:IF\s+EXISTS\s+)?(.*)", statement):
        return [("drop_table", re.match(NAME, table.strip())[1], "", "") for table in found[1].split(",")]
    if found := match(r"RENAME\s+TABLE\s+(.*)", statement):
        pairs = [re.match(NAME + r"\s+TO\s+" + NAME, pair.strip(), re.I) for pair in found[1].split(",")]
        return [("rename_table", pair[1], "", pair[2]) for pair in pairs]
    if not (found := match(r"ALTER\s+TABLE\s+" + NAME + r"\s+(.*)", statement)):
        return None
    table, steps = found[1], []
    for clause in split(found[2], ","):
        if one := match(r"CHANGE\s+(?:COLUMN\s+)?" + NAME + r"\s+" + NAME + r"\s.*", clause):
            if one[1].lower() != one[2].lower():
                steps.append(("rename_column", table, one[1], one[2]))
        elif one := match(r"RENAME\s+COLUMN\s+" + NAME + r"\s+TO\s+" + NAME, clause):
            steps.append(("rename_column", table, one[1], one[2]))
        elif re.match(r"RENAME\s+(INDEX|KEY)\b|DROP\s+(PRIMARY\s+KEY|INDEX|KEY|FOREIGN|CONSTRAINT)\b", clause, re.I):
            continue
        elif one := match(r"RENAME\s+(?:TO\s+|AS\s+)?" + NAME, clause):
            steps.append(("rename_table", table, "", one[1]))
            table = one[1]
        elif one := match(r"DROP\s+(?:COLUMN\s+)?" + NAME, clause):
            steps.append(("drop_column", table, one[1], ""))
        elif not re.match(r"(ADD|MODIFY|ALTER|ENGINE|CONVERT|DEFAULT|COLLATE|COMMENT|AUTO_INCREMENT|ROW_FORMAT|CHARSET|CHARACTER)\b", clause, re.I):
            return None
    return steps


def history(folder, version_table, schema):
    """The versions in order, each with the steps that lead to it: [(version, steps)]; the steps are None when rows are changed."""
    versions, previous = [], ""
    files = [file for file in os.listdir(folder) if file.endswith(".sql")]
    for file in sorted(files, key=lambda file: [int(number) for number in re.findall(r"\d+", file)[:2]]):
        with open(os.path.join(folder, file), encoding="utf-8", errors="replace") as text:
            statements = split(text.read(), ";")
        version, steps = "", []
        for statement in statements:
            if found := re.match(r"ALTER\s+TABLE\s+" + NAME + r"\s+CHANGE\s+(?:COLUMN\s+)?" + NAME + r"\s+" + NAME, statement, re.I):
                if found[1].lower() == version_table:
                    if not versions:
                        versions.append((found[2].removeprefix("required_"), []))
                    previous, version = found[2].removeprefix("required_"), found[3].removeprefix("required_")
                    if versions[-1][0] != previous:
                        steps = None                        # an update is missing between the two
                    continue
            more = steps_of(statement)
            steps = None if steps is None or more is None else steps + more
        if version:
            versions.append((version, steps))
    if not versions:
        versions = [(schema, [])]
    if versions[-1][0] != schema:
        sys.exit(f"{folder}: the last update is {versions[-1][0]}, and the database is {schema}")
    return versions


def add_history(base, name, folder, version_table, schema):
    versions = history(folder, version_table, schema)
    first = max((i for i, (_, steps) in enumerate(versions) if steps is None), default=0)
    known = [version for version, _ in versions]
    if first > known.index(OLDEST[name]):
        sys.exit(f"{name}: the update {versions[first][0]} changes the rows, or was not understood. A server of SQLite cannot make it: "
                 "write what it must do there, or move OLDEST and tell those who have an older database.")
    base.execute("CREATE TABLE content_history (position INTEGER NOT NULL PRIMARY KEY, action TEXT NOT NULL, tbl TEXT NOT NULL, name TEXT NOT NULL, new_name TEXT NOT NULL)")
    rows = []
    for version, steps in versions[first:]:
        rows += steps or [] if rows else []
        rows.append(("version", "", version, ""))
    base.executemany("INSERT INTO content_history VALUES (?, ?, ?, ?, ?)", [(i + 1, *row) for i, row in enumerate(rows)])
    return versions[first][0]


def publish(expansion, database, sources, core, output, upload):
    kind, file, version_table, updates = database
    name = f"{expansion}-{kind}"
    source = os.path.join(sources, f"{expansion}{file}.sqlite")
    with tempfile.TemporaryDirectory() as temporary:
        ready = os.path.join(temporary, f"{name}.sqlite")
        shutil.copyfile(source, ready)
        base = sqlite3.connect(ready)
        columns = [row[1] for row in base.execute(f"PRAGMA table_info({version_table})")]
        schemas = [column.removeprefix("required_") for column in columns if column.startswith("required_")]
        contents = [column.removeprefix("content_") for column in columns if column.startswith("content_")]
        if base.execute("PRAGMA quick_check(1)").fetchone()[0] != "ok" or len(schemas) != 1:
            sys.exit(f"{source} is not a good database: versions {schemas}")
        since = ""
        if updates:
            contents = [""]
            since = add_history(base, name, os.path.join(core, "sql", "updates", updates), version_table, schemas[0])
        elif len(contents) != 1 or base.execute("SELECT COUNT(*) FROM creature").fetchone()[0] < 10000:
            sys.exit(f"{source} is not a whole world: contents {contents}")
        base.commit()
        base.close()

        target = f"{name}-{schemas[0]}"
        whole = sha256(ready)
        if upload:
            published = gh("release", "download", RELEASE, "--pattern", f"{target}.txt", "--output", "-")
            if published.returncode == 0 and fields(published.stdout).get("database") == whole:
                print(f"{target} is already published")
                return
        path = os.path.join(output, target)
        with zipfile.ZipFile(path + ".zip", "w", zipfile.ZIP_DEFLATED, compresslevel=9) as archive:
            archive.write(ready, f"{name}.sqlite")
    with open(path + ".txt", "w", newline="\n") as text:
        text.write(f"schema = {schemas[0]}\ncontent = {contents[0]}\ndate = {datetime.datetime.now(datetime.timezone.utc).date()}\n"
                   f"size = {os.path.getsize(path + '.zip')}\nsha256 = {sha256(path + '.zip')}\ndatabase = {whole}\n")
    if upload:
        # the .txt last: it describes the .zip that is there
        for extension in (".zip", ".txt"):
            done = gh("release", "upload", RELEASE, path + extension, "--clobber")
            if done.returncode != 0:
                sys.exit(f"{target}{extension} was not published: {done.stderr}")
    print(f"{target}: {os.path.getsize(path + '.zip')} bytes" + (f", updates since {since}" if since else ""))


def main():
    expansion, sources, core, output = sys.argv[1:5]
    upload = "--upload" in sys.argv[5:]
    os.makedirs(output, exist_ok=True)
    if upload and gh("release", "view", RELEASE).returncode != 0:
        notes = "Downloaded by the servers that use SQLite, one for each version of the tables. Do not delete them: older servers need theirs."
        gh("release", "create", RELEASE, "--title", "Databases for SQLite", "--notes", notes, "--latest=false", check=True)
    errors = []
    for database in DATABASES:                              # a problem with one does not stop the others
        try:
            publish(expansion, database, sources, core, output, upload)
        except SystemExit as error:
            errors.append(str(error))
    if errors:
        sys.exit("\n".join(errors))


if __name__ == "__main__":
    main()
