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
GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games JOIN users ON games.user_id = users.user_id WHERE username='$USERNAME';")
BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games JOIN users ON games.user_id = users.user_id WHERE username='$USERNAME';")
echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo "Guess the secret number between 1 and 1000:"
read GUESS
TRIES=1
while true
do
  if [[ ! $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
  elif [[ $GUESS -gt $SECRET_NUMBER ]]; then 
    echo "It's lower than that, guess again:"
  elif [[ $GUESS -lt $SECRET_NUMBER ]]; then
    echo "It's higher than that, guess again:"
  else
    break
  fi

read GUESS
((TRIES++))
done

echo "You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!"

USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME';")
$PSQL "INSERT INTO games(user_id, guesses) VALUES ($USER_ID, $TRIES);" >/dev/null