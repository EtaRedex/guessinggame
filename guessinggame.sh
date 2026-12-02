
#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

function guessing_game {
    local correct_number=$(count_files)
    local guess

    echo "Guessing Game."
    echo "How many files are in the current directory?"

    while true
    do
        read -p "Enter your guess: " guess

        if [ "$guess" -eq "$correct_number" ] 2>/dev/null
        then
            echo "Congratulations! Your guess is correct!"
            break
        elif [ "$guess" -lt "$correct_number" ] 2>/dev/null
        then
            echo "Your guess is too low. Try again."
        else
            echo "Your guess is too high. Try again."
        fi
    done
}

guessing_game
