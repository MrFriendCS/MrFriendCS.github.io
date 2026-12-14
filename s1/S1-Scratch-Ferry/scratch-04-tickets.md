# 03 Ferry tickets

A group of passengers is boarding the ferry at Ardmhor.
Click the CalMac ticket for each passenger.
Your job is to make the ticket sprite use the passenger’s age to choose a ticket and keep a running count of each type.


## Learning intentions

- I am learning to use **selection** to choose what a program does based on an answer.
- I am learning to use **variables** to keep a running count.


## Success criteria

- I can use an age comparison to issue a Child ticket to anyone under 16 and an Adult ticket to anyone aged 16 or over.

- I can make the sprite announce one ticket type for each passenger and add one to the matching counter.

- I can test several passengers in a row and check the totals against my predictions.


## Explore the starter project

1. Open the starter project and select the **CalMac Ticket** sprite beneath the stage.

2. Click the ticket on the stage.
It already asks “How old is the passenger?” Enter an age in whole years and press Enter.

3. Look in **Sensing** for the rounded `answer` block.
Scratch stores the passenger’s reply here. You will compare this answer with 16.


## Choose the ticket

Use these ticket rules for the simulation.

| Passenger’s age | Message |
| --------------- | ------- |
| Under 16        | Child ticket |
| 16 or over      | Adult ticket |

1. From **Control**, snap an `if … then … else` block below the existing question.
For its condition, take the less-than block from **Operators** and fill it in to read `answer < 16`.

2. Inside **then**, add a timed **Looks** block to say **Child ticket** for 2 seconds.

3. Inside **else**, add a timed **Looks** block to say **Adult ticket** for 2 seconds.


## Count the tickets

1. In **Variables**, choose **Make a Variable**.
Create a variables named **Adult**.
Choose **For all sprites** and tick each variable so you can see the totals on the stage.

2. Directly below each announcement, inside the same branch, add a `change [variable] by (1)` block.
Choose the variable that matches that announcement.

3. Click the ticket and enter an age.
After the two-second announcement, check which counter changed.
Click again to enter the next passenger.


## Test your project

Note the two starting totals. Click the ticket once for each passenger below. Predict the message before you enter each age.

| Age | Expected message | Counter that increases by 1 |
| --- | ---------------- | --------------------------- |
| 15  | Child ticket     | Child |
| 16  | Adult ticket     | Adult |
| 70  | Adult ticket     | Adult |

Check that you have one more Child ticket and two more Adult tickets than when you started. Save your project.


## Stretch challenge — add a 65+ ticket

The ferry now issues a **65+ ticket** to passengers aged 65 or over. Passengers aged 16 to 64 still receive an Adult ticket.

1. Create a third variable called **65+** and tick it so its total appears on the stage.

2. Find the **else** branch that currently issues every Adult ticket.
Put a second `if … then … else` block inside it.
This is called **nested selection**.
Anyone who reaches this decision is already at least 16.

3. Use `answer < 65` for the new condition.
Move the Adult announcement and its counter block into the new **then** branch.
In the new **else** branch, say **65+ ticket** for 2 seconds and increase **65+** by 1.

Note the three totals, then test these passengers.
Each click should increase exactly one counter.

| Age | Expected ticket |
| --- | --------------- |
| 15  | Child |
| 16  | Adult |
| 64  | Adult |
| 65  | 65+ |

Check the changes against your starting totals.
You should have one more Child ticket, two more Adult tickets and one more 65+ ticket.
Save your extended project.
