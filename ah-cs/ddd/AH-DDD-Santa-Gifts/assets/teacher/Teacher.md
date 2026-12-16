# Santa Gifts | Advanced Higher teacher notes

## One starting database for three levels

Give each pupil a fresh copy of the same four-table **Santa.db**. National 5 and Higher use Child, Gift and Toy as before. Advanced Higher also uses Inspection. The extra table is visible in the database browser. Its foreign key points towards Gift. There are no triggers or changes to the original tables. A future exercise deleting a referenced gift with foreign keys enabled would need to handle its inspections first.

Keep a clean master. The National 5 and Higher exercises deliberately change allocations or prices. A copy already used for those exercises is unsuitable as the starting point for another class.

- **Pupil materials** are in the AH-DDD-Santa-Gifts folder. Open README.md. The supplied database is ready. Do not reload data.sql into it.
- **For an existing three-table master**, work on a backup. Run schema.sql, then the pupil assets/data.sql once. Check the Task 6 counts. Alternatively use the supplied four-table file directly.
- **For a GitHub site with a single download**, place the four-table master at the existing National 5 assets/Santa.db path and change the AH README download destination to `../../../n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Santa.db`. Higher already uses that path. Omit the duplicate AH database from the site. No repository changes have been made.
- **For a demonstration**, run solution.sql in one connection on a fresh four-table copy. Execute one numbered section at a time to see each result. Start afresh to repeat. Server examples in server.sql are for discussion only.
- **For SQL-only practice**, start at Task 6. For design practice, issue Tasks 1–5 before giving access to the database schema.

The source is the [National 5 database](https://github.com/MrFriendCS/MrFriendCS.github.io/blob/main/n5-cs/ddd/N5-DDD-Santa-Gifts/assets/Santa.db), Git blob bbe230358f418a227008ba0659ff34a6a8a7261d. The added inspection history is fictional.

## Model answers

### 1 · Requirements

Santa needs one correct loading list with no repeated parcel. Mrs Claus needs to reconcile the cost of that load and identify omitted parcels. The system decides which existing allocations are ready for the main sleigh.

| Input | Process | Output |
| --- | --- | --- |
| Gift ID, date, time, result | Validate the reference and outcome, then assign a check ID | Stored inspection with its ID |
| Inspection history and allocations | Find the latest check per gift and apply eligibility rules | Sorted loading list and exceptions |
| Unit costs and exchange rate | Add once per eligible parcel and convert the total | Count, pounds and kroner |

Allocating new gifts lies outside scope. The latest-ID rule depends on entering inspections in sequence. The underlying three tables must be preserved.

### 2 · Model ERD

![Four entities with attributes, keys and participation](ERD.svg)

Child and Toy are strong. Gift depends on both, even with its own identifier. Inspection depends on Gift. Each parent may have zero to many related records. Each dependent record requires exactly one parent on each link. Gift 15 initially has no inspection. Gift 1 has two checks with separate IDs. A missing link demonstrates optional participation on the gift side. The business rules establish the mandatory side.

### 3 · Data dictionary

The first three tables below describe the actual SQLite declarations. A dash means no declared size. SQLite does not enforce VARCHAR lengths just from the declaration. The existing name fields in Child allow NULL even though the earlier classroom dictionaries mark them as required.

| Entity | Attribute | Type | Size | Key | Required / validation |
| --- | --- | --- | --- | --- | --- |
| Child | childID | INT | – | PK | Yes, unique |
| Child | firstName | VARCHAR | 20 | | Nullable |
| Child | lastName | VARCHAR | 30 | | Nullable |
| Child | nice | BOOLEAN | – | | Nullable, 0 or 1 by convention |
| Toy | toyID | INT | – | PK | Yes, unique |
| Toy | name | VARCHAR | 50 | | Yes |
| Toy | cost | FLOAT | – | | Yes, pounds |
| Gift | giftID | INT | – | PK | Yes, unique |
| Gift | childID | INT | – | FK | Yes, references Child |
| Gift | toyID | INT | – | FK | Yes, references Toy |
| Inspection | checkID | INTEGER | – | PK | Generated, unique |
| Inspection | giftID | INTEGER | – | FK | Yes, references Gift |
| Inspection | checkDate | DATE | – | | Yes, supplied as YYYY-MM-DD |
| Inspection | checkTime | TIME | – | | Yes, supplied as HH:MM |
| Inspection | result | VARCHAR | 4 | | Yes, only Pass or Fail |

checkID is a surrogate key. Using giftID alone would reject a recheck. The CHECK limits result to two values. NOT NULL requires dates and times but does not verify calendar validity. An additional range check could restrict the hour to 0–23 and minutes to 0–59 in a validated input form.

### 4 · Query design

| Element | Task 10 |
| --- | --- |
| Sources and links | Child to Gift on childID and Gift to Toy on toyID |
| Row selection | nice = 1 |
| Group | Child ID, forename, surname |
| Calculations | Count allocation rows and sum their toy costs. Round displayed sum to 2 places |
| HAVING | Count ≥ 5 and sum ≥ £150 |
| Display | Group fields, giftCount, totalCost |
| Sort | totalCost descending, childID ascending |

Joining Inspection here would omit unchecked gifts and count rechecks more than once.

### 5–6 · Implementation

Use [schema.sql](schema.sql) on a three-table copy or [practice.sql](practice.sql) on the supplied four-table file. See [server.sql](server.sql) for the written server statements. SQLite opens a database file directly. The shared starter contains 200 children, 20 toys, 400 gifts and 402 inspections. PRAGMA foreign_key_check returns no rows.

### 7–20 · Expected results

[solution.sql](solution.sql) contains the numbered executable answers. [Results.md](Results.md) gives the complete output in execution order, including the full manifest.

| Task | Checkpoint |
| --- | --- |
| 7 | Toy IDs 5, 10, 19, 11, 16, 6. Both price boundaries appear. |
| 8 | Children 47, 73, 119 and 158. No allocation exists for any of them. |
| 9 | 11 toys. The first ten parcels contain coal twice, so only nine catalogue entries are represented. |
| 10 | Seumas Wright (56), 6 gifts, £211.89. Aimee Wright (81), 6 gifts, £165.51. Grouping by surname would merge them. |
| 11 | Toy 3 at £150. A comparison with MAX also returns ties. |
| 12 | 120 gifts above £30.9862. Each parcel contributes once to the mean. |
| 13 | 14 toys. The LEGO prices are £15.20, £18.49 and £46.99. The cheapest cannot beat any of these. The other two qualify. EXISTS looks for one cheaper LEGO row. |
| 14 | Gifts 15 and 20. |
| 15 | Gift 5 (check 400), 11 (11) and 19 (402). Selecting failures first would wrongly retain gift 1’s check 1 despite pass 399. |
| 16 | Check 11 changes to Pass. No new inspection took place. |
| 17 | Check 402 is removed. Check 18 remains, so gift 19 has passed. |
| 18 | Gifts 1, 16, 5 and 15 in time order. New IDs 403 and 404 show that AUTOINCREMENT did not reuse deleted ID 402. |
| 19 | Steven MacIsaac (28), Lewis Graham (31), Aimee Duncan (184). The inner query tests for any retained failure belonging to the current child. EXISTS returns a truth value, so multiple matches do not multiply the outer child row. A later pass permits loading. |
| 20 | 359 parcels, £12,327.49 or 159,271 kr. Gift 20 for child 200 is outstanding. |

### 21 · Testing and evaluation

Compare the Inspection definition in sqlite_master with the dictionary. Check the PK and types with PRAGMA table_info(Inspection), the link with PRAGMA foreign_key_list(Inspection), and the CHECK and AUTOINCREMENT clauses in the CREATE statement. Run each statement in [negative-tests.sql](negative-tests.sql) separately on a spare copy with foreign keys enabled. Each insert should fail.

| Evidence | Expected | Observed in model run |
| --- | --- | --- |
| Unknown gift 401 on clean master | Reject | Foreign key failure |
| Missing date | Reject | NOT NULL failure |
| Result Hold | Reject | CHECK failure |
| Gift 1, fail then pass | Load once | One manifest row |
| Gift 5, pass then fail | Hold at Task 15 | Check 400 is a failure |
| Gift 5 after repair | Load once | Pass 403, one manifest row |
| Gift 20 without a check | Hold | Only outstanding gift for a nice child |

**Independent arithmetic.** The original 400 allocations cost £12,394.48. Remove 40 coal parcels at 50p and the unchecked £46.99 LEGO Lamborghini. This leaves 359 parcels worth £12,327.49. Multiplying by 12.92 and rounding gives 159,271 kr. This shortcut applies to this particular dataset after the corrections.

**Fitness for purpose.** Santa can load every cleared parcel once and see which allocated parcel still needs a check. Mrs Claus can reconcile the load. The Chief Elf’s claim is false. Gift 20 has never passed. The manifest alone cannot identify children with no allocation, so keep the Task 8 report.

**Accuracy of output.** The independent total agrees with the manifest. Gift 1 appears once despite two inspections, and gift 20 is absent. The earlier failure for gift 5 does not exclude it after the repair.

**Improvement.** If elves enter checks late, the highest ID may refer to an older event. Validate dates and times, then select the latest event by date, time and finally ID to break ties. Preserve a correction history if supervisors need an audit trail.

### 22–25 · Further practice with HAVING

Use the corrected inspection history and the Sleigh view from Task 20. These four queries are read-only. If the connection has closed, rerun the model solution in order on a fresh copy.

| Task | Expected result | Teaching point |
| --- | --- | --- |
| 22 | Gift 5 has three checks. Gifts 1 and 16 have two each. | Count all checks, including the first. LatestCheck would give one row per inspected gift. |
| 23 | 16:01, 16:02 and 16:05 each have four passes. | WHERE selects the date, time range and passing records before grouping. HAVING tests the count for each minute. The correction to gift 11 matters at 16:02. |
| 24 | Five toy names qualify. The largest total is £3,600 for 24 dolls houses. | Both group tests must hold. The wooden pizzas meet the count threshold but total only £122.59. The 18 shark playsets cost £810 but miss the count threshold. |
| 25 | Only Seumas Wright, child 56, qualifies. His six parcels average £35.31 against a sleigh mean of approximately £34.34. | Divide £12,327.49 by 359 for the overall mean. Averaging the children’s means would give each child equal weight regardless of parcel count. Compare before rounding. |

## Course links

[Advanced Higher Computing Science course specification, version 5.0](https://www.sqa.org.uk/sqa/files_ccc/ah-course-spec-computing-science.pdf), printed pages 6–15. Tasks 1–4 cover requirements, relationships, participation, surrogate keys, the dictionary and query design. Tasks 5–6 address DDL and checking the implementation. Tasks 7–20 cover DML, HAVING, IN, NOT, BETWEEN, ANY, EXISTS, subqueries and explaining SQL. Task 21 covers testing and evaluation. Tasks 22–25 extend HAVING from a simple count to a comparison with a subquery. This is a DDD exercise, with the server-only syntax treated as written work.
