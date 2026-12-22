# N5 CS 2026 - Task 1 Part B


## Introduction

A ski centre measures the amount of new snowfall every day. 
They require a program to analyse the snowfall data.


### Problem description

The program will allow ski centre staff to enter a valid daily measurement of new snow in centimetres (between 0 and 60).
Each measurement greater than or equal to 0.5 cm will be stored and used to calculate the: 

- total of the stored snowfall measurements

- number of snowfall measurements included and not included in the analysis

- average snowfall.  

When the user enters that 0 cm of snow fell, the program will display the results of the analysis.

For any analysis of the data to be worthwhile, a total of at least 10 cm of snow must fall over a period of at least five days. 


### Examples of inputs and outputs 


#### Example 1

'''
Enter snowfall (in cm): 10.5
Enter snowfall (in cm): 0.3
Enter snowfall (in cm): 12.0
Enter snowfall (in cm): 5.6
Enter snowfall (in cm): 0.2
Enter snowfall (in cm): 0

The number of days snowfall lasted was: 5
2 days were not included in the calculations
The 3 stored measurements were as follows:
10.5
12.0
5.6
The average of the stored measurements is: 9.37
```

#### Example 2

```
Enter snowfall (in cm): 5.2
Enter snowfall (in cm): -2.4
Try again. Your value must be between 0 and 60: 0.3
Enter snowfall (in cm): 0

Not enough data for analysis.
```


## Program design (structure diagram)

![structure diagram](assets/sd.svg)


**1c** Using the problem description and the program design, implement the program in a language of your choice. 

    Ensure the program matches the design given.

    Print evidence of your program code.  (***15 marks***)


**1d** Complete the expected output below for the following normal test data:

- Snowfall 1: 5.01
- Snowfall 2: 0.22
- Snowfall 3: 70.3
- Re-entered snowfall 3: 0.48
- Snowfall 4: 4.9
- Snowfall 5: 1.14
- Snowfall 6: 0

(***2 marks***)

```
    Expected output

    …………………………………………………………………………………

    The number of days snowfall lasted was: …………

    ………… days were not included in the calculations

    The ………… stored measurements were as follows: 

    The average of the stored measurements is: ……………
```


**1e** With reference to your code, evaluate your program by commenting on the following:

- Fitness for purpose   (***1 mark***)

- Efficient use of programming constructs   (***1 mark***)

- Readability   (***1 mark***)
