# Simple Interest Calculator

A small Bash program that calculates the interest earned on a fixed principal. It prompts for the principal, annual percentage rate and time in years. The result excludes the original principal.

## Quick start

Run these commands in a terminal with Git and Bash installed. On Windows, use Git Bash.

~~~bash
git clone https://github.com/MustafaSoyy/simple-interest-calculator.git
cd simple-interest-calculator
bash simple-interest.sh
~~~

## Example

| Prompt | Enter |
| --- | ---: |
| Principal | 1000 |
| Annual rate in percent | 5 |
| Time in years | 2 |

~~~text
Simple Interest: 100
~~~

The calculation is **(1000 × 5 × 2) / 100 = 100**. For 5%, enter `5`, not `0.05`.

## Run the tests

~~~bash
bash tests/test.sh
~~~

The [test script](tests/test.sh) feeds valid and invalid inputs to the [calculator](simple-interest.sh) and checks the results and error exit codes. It exits on the first mismatch. No test framework is required.

## Limits

This programming exercise uses Bash integer arithmetic. Each input accepts 1–6 decimal digits, including leading zeros. Invalid or missing input exits with status 2. Fractional results are truncated (9.95 becomes 9). Compound interest is outside the scope of this exercise.
