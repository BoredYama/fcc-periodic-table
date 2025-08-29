#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $1 ]]
then
  # Check if argument is a number (atomic number)
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    ELEMENT_INFO=$($PSQL "SELECT e.atomic_number, e.name, e.symbol FROM elements e WHERE e.atomic_number = $1")
  else
    ELEMENT_INFO=$($PSQL "SELECT e.atomic_number, e.name, e.symbol FROM elements e WHERE e.symbol = '$1' OR e.name = '$1'")
  fi
  
  if [[ -z $ELEMENT_INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo "Element found: $ELEMENT_INFO"
  fi
else
  echo "Please provide an element as an argument."
fi
