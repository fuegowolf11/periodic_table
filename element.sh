#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

ELEMENT_RESULT=$($PSQL "
  SELECT 
    e.atomic_number, 
    e.name, 
    e.symbol, 
    t.type, 
    p.atomic_mass, 
    p.melting_point_celsius, 
    p.boiling_point_celsius 
  FROM elements e
  INNER JOIN properties p ON e.atomic_number = p.atomic_number
  INNER JOIN types t ON p.type_id = t.type_id
  WHERE e.atomic_number::VARCHAR = '$1' 
     OR e.symbol = '$1' 
     OR e.name ILIKE '$1'
  LIMIT 1
")

if [[ -z $ELEMENT_RESULT ]]
then
  echo "I could not find that element in the database."
else
  echo "$ELEMENT_RESULT" | while IFS="|" read ATOMIC_NUM NAME SYMBOL TYPE MASS MPC BPC
  do
    echo "The element with atomic number $ATOMIC_NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MPC celsius and a boiling point of $BPC celsius."
  done
fi

# update 1
# update 2
# update 3
# update 4
# update 5
# update 6
