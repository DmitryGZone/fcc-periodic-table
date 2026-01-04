#! /bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"
echo Test

# if empty
if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
else

# if it is not a number
if [[ ! $1 =~ ^[0-9]+$ ]]
then
# if it's a symbol
SELECTED_ELEMENT=$($PSQL"SELECT * FROM elements WHERE symbol='$1'")
  if [[ $SELECTED_ELEMENT ]]
  then
    echo $SELECTED_ELEMENT
  else
# if it isn't a symbol
  SELECTED_ELEMENT=$($PSQL"SELECT * FROM elements WHERE name='$1'")
  echo $SELECTED_ELEMENT
  fi

# this is a number
else
  SELECTED_ELEMENT=$($PSQL"SELECT * FROM elements WHERE atomic_number=$1")
  if [[ $SELECTED_ELEMENT ]]
  then
    echo $SELECTED_ELEMENT
  # if number doesn't exist
  else
    echo I could not find that element in the database.
  fi
fi
fi
# if not a number
# if not a symbol
# if not a name
#    if [[ ! $1 =~ ^[0-9]+$ ]]
#    then
  
# If you run ./element.sh 1, ./element.sh H, or ./element.sh Hydrogen,
# it should output only:
# The element with atomic number 1 is Hydrogen (H).
# It's a nonmetal, with a mass of 1.008 amu.
# Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.

# If the argument input to your element.sh script doesn't exist as
# an atomic_number, symbol, or name in the database, the only output should be:
# I could not find that element in the database.
