#!/bin/bash
# Prints facts about a chemical element from the periodic_table database.
# Usage: ./element.sh <atomic number | symbol | name>

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# without an argument there is nothing to look up
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# the argument may be an atomic number, a symbol or a name;
# single quotes are doubled so the input is safe inside SQL
INPUT=${1//\'/\'\'}
ELEMENT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements AS e INNER JOIN properties AS p USING(atomic_number) INNER JOIN types AS t USING(type_id) WHERE e.atomic_number::TEXT = '$INPUT' OR e.symbol = '$INPUT' OR e.name = '$INPUT'")

if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
  exit
fi

IFS="|" read -r ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT"
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
