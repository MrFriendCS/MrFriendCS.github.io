# H DDD - Santa Gifts

Database file: [Santa.db](../../../n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Santa.db "Download file")


## ERD

![ERD 1:M:1](../../../n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Diagrams/erd1.svg)


## Data Dictionary

### Entity: Child

| Attribute | Key   | Type    | Size  | Req'd | Validation |
| --------- | :---: | ----    | :---: | :---: | ---------- |
| childID   | PK    | Number  |       | Y     | |
| firstName |       | Text    | 20    | Y     | |
| lastName  |       | Text    | 30    | Y     | |
| nice      |       | Boolean |       | Y     | |


### Entity: Gift

| Attribute | Key   | Type   | Size  | Req'd | Validation |
| --------- | :---: | ----   | :---: | :---: | ---------- |
| giftID    | PK    | Number |       | Y     | |
| childID   | FK    | Number |       | Y     | Exists in Child table |
| toyID     | FK    | Number |       | Y     | Exists in Toy table |


### Entity: Toy

| Attribute | Key   | Type   | Size  | Req'd | Validation |
| --------- | :---: | ----   | :---: | :---: | ---------- |
| toyID     | PK    | Number |       | Y     | |
| name      |       | Text   | 60    | Y     | |
| cost      |       | Number |       | Y     | Range: >= 0 |


## Introduction

For as long as anyone can remember, Santa has been keeping lists on paper.
This causes the elves no end of problems when they get nibbled by a reindeer or Mrs Claus has a tidy up and throws out an old scrap of paper that Santa still needs.

The elves have decided to modernise to help keep track of the data that's needed for such a massive operation.
They are starting with a small database, to help Santa with the transition, to see who's been nice, or naughty, and the gifts that Santa will deliver.


## Tasks

Ensure that all column names are meaningful.

1. Display the total number of children.

2. Display the number of gifts.

3. Display the full names of all children whose surnames start with `Mac` or `Mc`.
Forenames are to be alphabetical.
Create an output similar to the one below.

    | Forename | Surname |
    | -------- | ------- |
    | Bert     | MacDonald |
    | Cat      | McKeown |
    | Donald   | MacNeil |
    | ...      | ... |

4. Display only the LEGO toys.

5. Calculate the total cost of all the gifts:

    | Cost (£) |
    | -------- |
    | 12394.48 |

6. Santa's local currency is Norwegian Kroner, with £1 = 12.92 kr.
Display the total cost of all the toys in Kroner, rounded to 0 decimal places.

7. Santa estimates that it costs about £15 per gift, but Mrs Claus thinks it's more.
Calculate the correct value.

8. For each surname, display how many children have that surname.

9. Display how many children have been nice, and how many have not.
Create an output similar to the one below.

    | Naughty / Nice | Number of Children |
    | -------------- | ------------------ |
    | 0              | 17 |
    | 1              | 183 |

10. By surname, display how many children have been naughty.
Sort by naughtiest surname first, then alphabetically by surname.
Create an output similar to the one below.

    | Surname | Number of Children |
    | ------- | ------------------ |
    | Smith   | 6 |
    | Smyth   | 6 |
    | Jones   | 2 |
    | ...     | ... |

11. Due to increased productivity, all of the costs have decreased by 5%.
Change the price of all the toys accordingly.

12. Unfortunately, the price of coal has also been reduced by 5%.
It should still be 50p.
Correct this error.

13. Show the details of all the toys to show that these changes have been made.

14. By chance, some children get more presents than others.
Who is getting the most, and how many will they get?
Only include nice children.

    1. Create an output similar to the one below.

        | childID | Forename | Surname    | No of Gifts |
        | ------- | -------- | -------    | ----------- |
        | 894     | Billy    | Bragg      | 7 |
        | 739     | Paddy    | McAloon    | 7 |
        | 421     | Jimmy    | Somerville | 6 |
        | ...     | ...      | ...        | ... |

    2. Create an output similar to the one below.
    
        | maxGifts |
        | -------- | 
        | 7 |

    3. Create a final output similar to the one below.
    
        | childID | Forename | Surname    | No of Gifts |
        | ------- | -------- | -------    | ----------- |
        | 894     | Billy    | Bragg      | 7 |
        | 739     | Paddy    | McAloon    | 7 |
    
    **N.B.** The result of one VIEW can be used in another VIEW.

{:start="15"}
15. Will every child get a gift?
Display how many children will get a gift of some description.
Coal is a gift, just not a nice one!
Create an output similar to the one below.

    | Recipients |
    | ---------- |
    | 196 |

16. Santa's elves have been watching!
Change everyone with your surname to show they've been naughty.

17. Ensure that everyone with your surname only gets a `Lump of coal`.

    1. Create a query to display the required childID values.

    2. Use the query as a subquery:

        ```sql
        ...
            WHERE childID IN 
                (SELECT childID
                    FROM ...
                                );
        ```

{:start="18"}
18. Display all the details from `Child`, `Gift`, and `Toy` for all the children with your surname.
Sort forenames alphabetically.

19. Some children will get a lump of coal.
Who is getting the most, and how many lumps will they get?
Sort the names, forename and surname, alphabetically.

**N.B.** Two VIEWs could be useful.

{:start="20"}
20. Mrs Claus feels that Santa has been too generous again this year.
Replace the most expensive toy(s) in the Toy table with the following toy.

    | gift                                   | cost |
    | ----                                   | ---- |
    | Squishmallows Squish-a-Longs - 14 Pack | 18.00 |

    **N.B.** A sub-query could be useful.

{:start="21"}
21. Write the SQL to show the modified toy record.
