#!/bin/bash
# Simple interest calculator using user inputs: principal, rate, and time

echo "Enter the principal:"
read principal
echo "Enter rate of interest per year:"
read rate
echo "Enter time period in years:"
read time

interest=$(( (principal * rate * time) / 100 ))
echo "Simple Interest: $interest"
