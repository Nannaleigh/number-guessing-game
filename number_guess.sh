#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"


echo "Enter your username:"
read USERNAME

USER_SEARCH=$($PSQL "SELECT username FROM users WHERE username = '$USERNAME';")

if [[ -z $USER_SEARCH  ]] 
then
#if not found
echo "Welcome, $USERNAME! It looks like this is your first time here."
#insert into database
$PSQL "INSERT INTO users (username) VALUES('$USERNAME');" >/dev/null
else
#if found
GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games JOIN users ON games.user_id = users.user_id WHERE username='$USERNAME'")
BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games JOIN users ON games.user_id = users.user_id WHERE username='$USERNAME'")
echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo "Guess the secret number between 1 and 1000:"
read GUESS

if [[ ! $GUESS =~ ^[0-9]+$ ]] 
  then
 echo "That is not an integer, guess again:"
else 
  if [[ $GUESS -gt $SECRET_NUMBER]] 

  then 

  elif [[ $GUESS -lt $SECRET_NUMBER]] 
  then

  else
  fi
fi

    SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))