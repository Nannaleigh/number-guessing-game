#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"


echo "Enter your username:"
read USERNAME

USER_SEARCH = echo $($PSQL "SELECT username FROM users WHERE username = $USERNAME;")


#if user not found
if [[ -z !$USER_SEARCH  ]] 
then
GAMES_PLAYED = echo $($PSQL "SELECT COUNT(*) FROM games JOIN users ON games.user_id = users.user_id WHERE username=$USERNAME")
echo "Welcome, $USERNAME! It looks like this is your first time here!"
#insert into database
$($PSQL "INSERT INTO users (username) VALUES($USERNAME);")
fi

#user found - welcome back

    #print "Welcome back <username>! You have played <games_played> games,
    #and your best game took <best_game> guesses."


    echo $(( RANDOM % 1000 + 1 ))