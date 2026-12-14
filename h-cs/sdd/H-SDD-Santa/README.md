# H SDD - Santa's List


## Introduction

It's the most wonderful time of the year, unless you work at the North Pole where the stress levels are high!
Santa's Chief Technology Elf (CTE) wants a new system for working with the naughty and nice list.
It must store the names of all the children, find out whether each child has been naughty or nice, and allocate each child a gift from Santa.
In addition, it will need to display statistics about the children on the list.

The CTE realises that this is a huge task, so a proof of concept is needed to give an idea of what could be possible.

The decision as to whether a child has been naughty or nice will be done randomly, with 5% of children being placed on the naughty list.
This is not the live system, so nobody will miss out!


## Assumptions

- Naughty children get a lump of coal as their gift.

- The data is correctly formatted in all file provided by the CTE.


## Design (Structure diagram)

![Structure Diagram](assets/sd1.png)


## Tasks

1. Create a comprehensive test plan for the program.  Use OneNote.

2. Implement a program that matches the structure diagram above.
Ensure the code is efficient.

3. Use the test plan to check that the program works correctly.


### User experience

Below is an example of the user experience.

```
Santa's Gift List
-----------------

How many children? 3

Enter the name of each child:

  Name of child 1: Wendy
  Name of child 2: Peter
  Name of child 3: John

Gifts:

  Is Wendy nice? yes
    Wendy - Tennis ball

  Is Peter nice? no
    Peter - Lump of coal
      
  Is John nice? yes
    John - Fidget toy

Statistics:

  Children: 3
    Naughty: 1
    Nice: 2

=================
```
