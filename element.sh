#! /bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

# if empty
if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
else

# if it is not a number
if [[ ! $1 =~ ^[0-9]+$ ]]
then
# if it's a symbol
SELECTED_ELEMENT=$($PSQL"SELECT atomic_number FROM elements WHERE symbol='$1'")
  if [[ $SELECTED_ELEMENT ]]
  then
    echo -e "The element with atomic number $SELECTED_ELEMENT is\
            $($PSQL"SELECT name FROM elements WHERE atomic_number=$SELECTED_ELEMENT") ($1). It's a\
            $($PSQL"SELECT type FROM types JOIN properties ON properties.type_id = types.type_id WHERE properties.atomic_number=$SELECTED_ELEMENT"), with a mass of\
            $($PSQL"SELECT atomic_mass FROM properties WHERE atomic_number=$SELECTED_ELEMENT") amu.\
            $($PSQL"SELECT name FROM elements WHERE symbol='$1'")\
            has a melting point of\
            $($PSQL"SELECT melting_point_celsius FROM properties WHERE atomic_number=$SELECTED_ELEMENT") celsius and a boiling point of\
            $($PSQL"SELECT boiling_point_celsius FROM properties WHERE atomic_number=$SELECTED_ELEMENT") celsius." | tr -s ' '

# The element with atomic number 1 is Hydrogen (H).
# It's a nonmetal, with a mass of 1.008 amu.
# Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.

  else
# if it isn't a symbol
  SELECTED_ELEMENT=$($PSQL"SELECT atomic_number FROM elements WHERE name='$1'")
  if [[ $SELECTED_ELEMENT ]]
  then
    echo -e "The element with atomic number $SELECTED_ELEMENT is\
            $1 ($($PSQL"SELECT symbol FROM elements WHERE name='$1'")). It's a\
            $($PSQL"SELECT type FROM types JOIN properties ON properties.type_id = types.type_id WHERE properties.atomic_number=$SELECTED_ELEMENT"), with a mass of\
            $($PSQL"SELECT atomic_mass FROM properties WHERE atomic_number=$SELECTED_ELEMENT") amu.\
            $($PSQL"SELECT name FROM elements WHERE atomic_number=$SELECTED_ELEMENT")\
            has a melting point of\
            $($PSQL"SELECT melting_point_celsius FROM properties WHERE atomic_number=$SELECTED_ELEMENT") celsius and a boiling point of\
            $($PSQL"SELECT boiling_point_celsius FROM properties WHERE atomic_number=$SELECTED_ELEMENT") celsius." | tr -s ' '
  fi
  fi

# this is a number
else
  NAME=$($PSQL"SELECT name FROM elements WHERE atomic_number = $1")
  SYMBOL=$($PSQL"SELECT symbol FROM elements WHERE atomic_number = $1")
  if [[ $NAME ]]
  then
    echo -e "The element with atomic number $1 is\
            $NAME ($SYMBOL). It's a\
            $($PSQL"SELECT type FROM types JOIN properties ON properties.type_id = types.type_id WHERE properties.atomic_number=$1"), with a mass of\
            $($PSQL"SELECT atomic_mass FROM properties WHERE atomic_number = $1") amu.\
            $NAME has a melting point of\
            $($PSQL"SELECT melting_point_celsius FROM properties WHERE atomic_number = $1") celsius and a boiling point of\
            $($PSQL"SELECT boiling_point_celsius FROM properties WHERE atomic_number = $1") celsius." | tr -s ' '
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
