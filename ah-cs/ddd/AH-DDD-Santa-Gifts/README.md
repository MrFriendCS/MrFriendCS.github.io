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


## Part 1 - Mrs Claus checks the bill

Give calculated columns meaningful names.
Use a single SELECT for each task in this section, with subqueries where appropriate.

1. Display toy ID, name and cost for toys costing from £15.20 to £30 inclusive.
Exclude toys 4 and 9 using NOT IN. Sort by decreasing cost then increasing toyID.

2. Who has Santa forgotten? Use NOT EXISTS to list the ID and full name of each nice child with no gift.
Sort by child ID.

3. The first box holds gifts 1 to 10 inclusive.
Use a subquery to list the ID and name of every toy absent from that box, in toy ID order.

4. Mrs Claus wants to check generous allocations.
For nice children with at least five gifts worth at least £150 **in total**, display child ID, forename, surname, number of gifts and total cost rounded to two decimal places. Sort highest total first, then by child ID. Include all allocations regardless of inspection status.

5. Display the ID, name and cost of every toy sharing the highest catalogue price. Sort by toy ID.
Your query must still work if the price changes.

6. Show the gift ID, toy name and cost of each gift costing more than the mean cost of all 400 gifts, including coal.
Compare with the unrounded mean. Sort by decreasing cost then gift ID.

7. Display the ID, name and cost of every toy costing more than **at least one** toy whose name starts with LEGO.
LEGO toys themselves may qualify. Sort by toy ID. Write a server SQL version using ANY and run an equivalent SQLite version using EXISTS. Explain whether the cheapest LEGO toy qualifies.


## Part 2 - The red sticker

{:start="8"}
8. List the gift IDs that have never been checked, in ascending order.

9. Create a temporary view called LatestCheck containing the most recent inspection row for each inspected gift.
Use a subquery in WHERE.
Display the gift ID, check ID and result of current failures in gift ID order.
Explain why filtering out passes before finding the highest check ID would give the wrong answer for gift 1.

10. The inspector confirms that the only check for gift 11 on 23 December 2026 was typed incorrectly.
Correct the result to Pass and display the complete record.

11. An elf scanned the wrong barcode at 08:30 on 24 December 2026.
Delete only that inspection for gift 19.
Display its remaining history and explain its current status.

12. The elves hand you two new results.
Add both without supplying check IDs.
Use LatestCheck to show the gift ID, check ID, time and result for current checks made on 24 December 2026 between 08:00 and 08:50 inclusive, earliest first.

    | Gift | Date       | Time  | Result |
    | ---- | ----       | ----  | ------ |
    | 5    | 2026-12-24 | 08:40 | Pass |
    | 15   | 2026-12-24 | 08:50 | Pass |

13. Before running the following query, predict what it reports.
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


## Part 3 - Clear the sleigh for take-off

{:start="14"}
14. Create a temporary view called Sleigh.
Include only non-coal gifts for nice children whose parcel passed its latest check.
Produce three reports.

    - List gift ID, child ID, forename, surname, toy name and cost.
    Sort by surname, forename, child ID and gift ID, all ascending.
    
    - Show the parcel count and total value in pounds to two decimal places and in Norwegian kroner to the nearest kr.
    Use £1 = 12.92 kr and convert the whole total before rounding.
    
    - List, in ascending order, the IDs of all gifts allocated to nice children but missing from this sleigh.

15. Test the Chief Elf’s claim. On a disposable copy, test a missing date, an unknown gift and an invalid result.
Compare your table definition with the design. Record expected and actual results for a failed check followed by a pass, a pass followed by a fail before Task 18, and an unchecked parcel.
Check the final count and value independently.
Evaluate fitness for purpose and accuracy of output separately.
Recommend one improvement to the way the elves record checks.


## Part 4 - Mrs Claus asks for a final report

The sleigh is ready, but Mrs Claus wants to know where the elves spent their time and money.
Use **GROUP BY and HAVING** in each answer.
Continue in the same connection after Task 20, with the corrections from Tasks 16–18 in place.
Keep the Task 21 tests on a separate copy.

{:start="16"}
16. **Back to the workshop.**
Which parcels were inspected more than once? Use the full Inspection history.
Display the gift ID and number of inspections, including the first check.
Show the most frequently checked parcels first, then sort by increasing gift ID.

17. **Four busy benches.**
The four benches can each pass one parcel per minute.
On 23 December 2026, between 16:00 and 16:05 inclusive, at which times did the elves record exactly four passes in the same minute? Display the time and number of passes in chronological order. Explain which conditions belong in WHERE and which belong in HAVING.

18. **High-value loads.**
Using the Sleigh view, find the toy names that appear on at least 20 parcels and account for at least £600 in total.
Display the toy name, parcel count and combined cost rounded to two decimal places.
Sort by decreasing total cost, then alphabetically by toy name.

19. **Above-average presents.**
Santa wants to know which children have at least three parcels on the main sleigh and a mean parcel cost above the mean for all parcels on that sleigh.
Use a subquery in HAVING to calculate the overall mean.
Include every parcel in that calculation, even if its recipient has fewer than three parcels.
Compare the unrounded means.
Display child ID, forename, surname, parcel count and mean cost rounded to two decimal places.
Sort by decreasing displayed mean, then increasing child ID.
