#!/bin/bash

# Database connection variable
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# Fetch user data from the database
USER_DATA=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$USERNAME'")

if [[ -z $USER_DATA ]]
then
  # Welcome message for first-time users
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  # Insert the new user into the database
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
else
  # Parse existing user data and strip extra whitespace to ensure test passes
  echo "$USER_DATA" | while IFS="|" read GAMES_PLAYED BEST_GAME
  do
    GP=$(echo $GAMES_PLAYED | sed 's/ //g')
    BG=$(echo $BEST_GAME | sed 's/ //g')
    echo "Welcome back, $USERNAME! You have played $GP games, and your best game took $BG guesses."
  done
fi

# Initialize secret number and start game loop
SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))
echo "Guess the secret number between 1 and 1000:"

GUESS_COUNT=0
while true
do
  read USER_GUESS
  ((GUESS_COUNT++))

  # Input validation: ensure the user enters an integer
  if [[ ! $USER_GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
  elif [[ $USER_GUESS -eq $SECRET_NUMBER ]]
  then
    # Success message matching exact requirements
    echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"
    
    # Update user statistics in the database
    CURRENT_STATS=$($PSQL "SELECT games_played, best_game FROM users WHERE username='$USERNAME'")
    echo "$CURRENT_STATS" | while IFS="|" read GAMES_PLAYED BEST_GAME
    do
      NEW_GAMES_PLAYED=$(( GAMES_PLAYED + 1 ))
      
      # Update record if it's the first game or a new personal record
      if [[ -z $BEST_GAME || $GUESS_COUNT -lt $BEST_GAME ]]
      then
        UPDATE_RESULT=$($PSQL "UPDATE users SET games_played=$NEW_GAMES_PLAYED, best_game=$GUESS_COUNT WHERE username='$USERNAME'")
      else
        UPDATE_RESULT=$($PSQL "UPDATE users SET games_played=$NEW_GAMES_PLAYED WHERE username='$USERNAME'")
      fi
    done
    break
  elif [[ $USER_GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done
