# AH DDD – Santa Gifts | The final sleigh check


Database file: [Santa.db](../../../n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Santa.db "Download file")


## ERD

![ERD 1:M:1](../../../n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Diagrams/erd2.svg)


## Data Dictionary

### Entity: Child

| Attribute | Key   | Type    | Size  | Req'd | Validation |
| --------- | :---: | ----    | :---: | :---: | ---------- |
| childID   | PK    | Integer |       | Y     | |
| firstName |       | Varchar | 20    | Y     | |
| lastName  |       | Varchar | 30    | Y     | |
| nice      |       | Boolean |       | Y     | |


### Entity: Toy

| Attribute | Key   | Type    | Size  | Req'd | Validation |
| --------- | :---: | ----    | :---: | :---: | ---------- |
| toyID     | PK    | Integer |       | Y     | |
| name      |       | Varchar | 50    | Y     | |
| cost      |       | Float   |       | Y     | |


### Entity: Gift

| Attribute | Key   | Type    | Size  | Req'd | Validation |
| --------- | :---: | ----    | :---: | :---: | ---------- |
| giftID    | PK    | Integer |       | Y     | |
| childID   | FK    | Integer |       | Y     | Exists in Child table |
| toyID     | FK    | Integer |       | Y     | Exists in Toy table |


### Entity: Inspection

| Attribute | Key   | Type    | Size  | Req'd | Validation |
| --------- | :---: | ----    | :---: | :---: | ---------- |
| checkID   | PK    | Integer |       | Y     | |
| giftID    | FK    | Integer |       | Y     | Exists in Gift table |
| checkDate |       | Date    |       | Y     | |
| checkTime |       | Time    |       | Y     | |
| result    |       | Varchar | 4     | Y     | Restricted Choice: Pass, Fail |


## Christmas Eve, 08:35

"Every parcel has passed," says the Chief Elf. "I checked the list myself."

"Then why," asks Mrs Claus, "is there a parcel on my desk with a red sticker on it?"

The elves keep every inspection result.
A parcel can pass, fall off the conveyor belt and fail its next inspection.
A repaired parcel can pass again.
Santa needs to know which gifts he can load **now**.

Each gift is one parcel.
Each inspection belongs to one gift.
The elves enter checks in order and never backdate them.
The highest **checkID for that gift** gives its current result.
An unchecked gift stays in the workshop.
Coal travels on a separate sleigh.


## Getting started

Leave Child, Toy, and Gift tables unchanged.
Work in order and keep the same connection open for temporary views.


### Assumptions

- A child may have no gifts.

- A toy may appear in several parcels or none.

- Two parcels can contain the same toy for the same child.


## Part 1 · Design the inspection log

1. State the purpose of the system.
Give one requirement each for Santa and Mrs Claus.
Group the functional requirements under input, process and output.
Identify one boundary and one constraint.

2. Study this extract from the inspection log.
Draw the four-entity ERD with attributes, keys, strong and weak entities, named relationships, cardinality and participation. Explain what the absence of a line from gift 15 tells you and why two results for gift 1 are allowed.

   ![Gift 1 links to checks 1 and 399. Gift 5 links to checks 5 and 400.
   Gift 15 has no link.](assets/occurrences.svg)

3. Produce a data dictionary for all four tables.
Use the existing definitions for the first three.
For Inspection, the database generates a unique integer checkID.
Each row must reference an existing gift and record a date, a time and a result of exactly Pass or Fail.
Explain why giftID alone would make a poor primary key.
Identify a surrogate key.

4. Design the query for Task 10 before writing SQL.
Show the source tables, links, fields, row criteria, calculation, grouping, group criteria and sort order.

5. Write the SQL to create Inspection with the constraints in Task 3.
If Inspection is already supplied, test your design under the name PracticeInspection, then drop **only** PracticeInspection. Otherwise create Inspection and run [data.sql](assets/data.sql) once. Separately, write the server SQL to create and later drop an empty practice database called SleighPractice. Do not run these server commands in SQLite.

6. Count the records in each table.
You should have 200 children, 20 toys, 400 gifts and 402 inspections.
Check for broken foreign key links.
If the counts differ, restart with a fresh copy.


## Part 2 · Mrs Claus checks the bill

Give calculated columns meaningful names.
Use a single SELECT for each task in this section, with subqueries where appropriate.

{:start="7"}
7. Display toy ID, name and cost for toys costing from £15.20 to £30 inclusive.
Exclude toys 4 and 9 using NOT IN. Sort by decreasing cost then increasing toyID.

8. Who has Santa forgotten? Use NOT EXISTS to list the ID and full name of each nice child with no gift.
Sort by child ID.

9. The first box holds gifts 1 to 10 inclusive.
Use a subquery to list the ID and name of every toy absent from that box, in toy ID order.

10. Mrs Claus wants to check generous allocations.
For nice children with at least five gifts worth at least £150 **in total**, display child ID, forename, surname, number of gifts and total cost rounded to two decimal places. Sort highest total first, then by child ID. Include all allocations regardless of inspection status.

11. Display the ID, name and cost of every toy sharing the highest catalogue price. Sort by toy ID.
Your query must still work if the price changes.

12. Show the gift ID, toy name and cost of each gift costing more than the mean cost of all 400 gifts, including coal.
Compare with the unrounded mean. Sort by decreasing cost then gift ID.

13. Display the ID, name and cost of every toy costing more than **at least one** toy whose name starts with LEGO.
LEGO toys themselves may qualify. Sort by toy ID. Write a server SQL version using ANY and run an equivalent SQLite version using EXISTS. Explain whether the cheapest LEGO toy qualifies.


## Part 3 · The red sticker

{:start="14"}
14. List the gift IDs that have never been checked, in ascending order.

15. Create a temporary view called LatestCheck containing the most recent inspection row for each inspected gift.
Use a subquery in WHERE.
Display the gift ID, check ID and result of current failures in gift ID order.
Explain why filtering out passes before finding the highest check ID would give the wrong answer for gift 1.

16. The inspector confirms that the only check for gift 11 on 23 December 2026 was typed incorrectly.
Correct the result to Pass and display the complete record.

17. An elf scanned the wrong barcode at 08:30 on 24 December 2026.
Delete only that inspection for gift 19.
Display its remaining history and explain its current status.

18. The elves hand you two new results.
Add both without supplying check IDs.
Use LatestCheck to show the gift ID, check ID, time and result for current checks made on 24 December 2026 between 08:00 and 08:50 inclusive, earliest first.

    | Gift | Date       | Time  | Result |
    | ---- | ----       | ----  | ------ |
    | 5    | 2026-12-24 | 08:40 | Pass |
    | 15   | 2026-12-24 | 08:50 | Pass |

19. Before running the following query, predict what it reports.
Explain the link to the outer query and why a child appears at most once.
Run it and explain how a child on this list can still receive a gift.

    ```sql
    SELECT childID,
           firstName,
           lastName
        FROM Child
        WHERE nice = 1
          AND EXISTS
              (SELECT 1
                   FROM Gift,
                        Inspection
                   WHERE Gift.giftID = Inspection.giftID
                     AND Gift.childID = Child.childID
                     AND result = 'Fail')
        ORDER BY childID ASC;
    ```


## Part 4 · Clear the sleigh for take-off

{:start="20"}
20. Create a temporary view called Sleigh.
Include only non-coal gifts for nice children whose parcel passed its latest check.
Produce three reports.

    - List gift ID, child ID, forename, surname, toy name and cost.
    Sort by surname, forename, child ID and gift ID, all ascending.
    
    - Show the parcel count and total value in pounds to two decimal places and in Norwegian kroner to the nearest kr.
    Use £1 = 12.92 kr and convert the whole total before rounding.
    
    - List, in ascending order, the IDs of all gifts allocated to nice children but missing from this sleigh.

21. Test the Chief Elf’s claim. On a disposable copy, test a missing date, an unknown gift and an invalid result.
Compare your table definition with the design. Record expected and actual results for a failed check followed by a pass, a pass followed by a fail before Task 18, and an unchecked parcel.
Check the final count and value independently.
Evaluate fitness for purpose and accuracy of output separately.
Recommend one improvement to the way the elves record checks.


## Part 5 · Mrs Claus asks for a final report

The sleigh is ready, but Mrs Claus wants to know where the elves spent their time and money.
Use **GROUP BY and HAVING** in each answer.
Continue in the same connection after Task 20, with the corrections from Tasks 16–18 in place.
Keep the Task 21 tests on a separate copy.

{:start="21"}
22. **Back to the workshop.**
Which parcels were inspected more than once? Use the full Inspection history.
Display the gift ID and number of inspections, including the first check.
Show the most frequently checked parcels first, then sort by increasing gift ID.

23. **Four busy benches.**
The four benches can each pass one parcel per minute.
On 23 December 2026, between 16:00 and 16:05 inclusive, at which times did the elves record exactly four passes in the same minute? Display the time and number of passes in chronological order. Explain which conditions belong in WHERE and which belong in HAVING.

24. **High-value loads.**
Using the Sleigh view, find the toy names that appear on at least 20 parcels and account for at least £600 in total.
Display the toy name, parcel count and combined cost rounded to two decimal places.
Sort by decreasing total cost, then alphabetically by toy name.

25. **Above-average presents.**
Santa wants to know which children have at least three parcels on the main sleigh and a mean parcel cost above the mean for all parcels on that sleigh.
Use a subquery in HAVING to calculate the overall mean.
Include every parcel in that calculation, even if its recipient has fewer than three parcels.
Compare the unrounded means.
Display child ID, forename, surname, parcel count and mean cost rounded to two decimal places.
Sort by decreasing displayed mean, then increasing child ID.
