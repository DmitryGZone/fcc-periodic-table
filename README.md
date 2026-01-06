# Periodic Table Database

This project is part of the freeCodeCamp Relational Database certification.

It includes:
- PostgreSQL database dump (`periodic_table.sql`)
- Bash script for querying element data (`element.sh`)


## Restore the database

```bash
psql -U postgres < periodic_table.sql
```


## Usage

Run the script to get information about an element by atomic number, symbol, or name:

```bash
./element.sh <element>
```


## Example

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```