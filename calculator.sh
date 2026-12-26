#!/bin/bash

while true; do
    echo "========================="
    echo "   Simple Bash Calculator"
    echo "========================="
    echo "1. Addition (+)"
    echo "2. Subtraction (-)"
    echo "3. Multiplication (*)"
    echo "4. Division (/)"
    echo "5. Exit"
    read -p "Choose an option [1-5]: " choice

    if [ "$choice" -eq 5 ]; then
        echo "Exiting calculator. Goodbye!"
        break
    fi

    if [[ ! "$choice" =~ ^[1-4]$ ]]; then
        echo "Invalid choice. Please select 1-5."
        continue
    fi

    read -p "Enter first number: " num1
    read -p "Enter second number: " num2

    case $choice in
        1)
            result=$(echo "$num1 + $num2" | bc -l)
            echo "Result: $num1 + $num2 = $result"
            ;;
        2)
            result=$(echo "$num1 - $num2" | bc -l)
            echo "Result: $num1 - $num2 = $result"
            ;;
        3)
            result=$(echo "$num1 * $num2" | bc -l)
            echo "Result: $num1 * $num2 = $result"
            ;;
        4)
            if [ "$(echo "$num2 == 0" | bc -l)" -eq 1 ]; then
                echo "Error: Division by zero is not allowed."
            else
                result=$(echo "scale=4; $num1 / $num2" | bc -l)
                echo "Result: $num1 / $num2 = $result"
            fi
            ;;
    esac
    echo ""
done

