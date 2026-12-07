# N5 SDD - Result Part 7


## Introduction

A user wants an automatic grading system that will find the average of 3 scores, and then classify the average score using the table below.  Only scores from ***0*** to ***100*** are acceptable.

The scores the user enters will be stored for later use.

| Mark    | Grade |
| :--:    | :---: |
| 70+     | A |
| 60 - 69 | B |
| 50 - 59 | C |
| 40 - 49 | D |
| 0 - 39  | No Award |


## Tasks

1. Create a comprehensive test plan for the program.  Use OneNote.

2. Implement a program that matches the structure diagram below. Ensure the code is efficient.

3. Use the test plan to check that the program works correctly.

4. Ensure the code is readable by using:

   1. Meaningful identifiers.
   2. Internal commentary.
   3. Whitespace.


## Design (Structure diagram)

![Structure Diagram](assets/sd7.png)


## User experience

Below is an example of the user experience.

```python
Test Results
------------

Enter the score:

  Test 1: 65
  Test 2: 85
  Test 3: 65

Results
-------

  Score 1: 65
  Score 2: 85
  Score 3: 65

  Average: 72

  Grade: A
============
```
