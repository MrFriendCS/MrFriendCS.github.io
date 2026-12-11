# 06 The Parcel Desk


## Learning intention

I am learning to turn a customer’s brief into a program and use tests to refine it.


## Success criteria

- My plan identifies the input, two values to store, the decision and the stopping rule.
- My program records three parcels, counts the heavy ones and reports the heavy total.
- I can compare expected and actual results, explain a design choice and show a tested refinement.


## A brief from the parcel desk

The ferry accepts exactly **three parcels** per batch.
Ask for each parcel’s mass in kg.
A parcel is heavy if it weighs **10 kg or more**.
After the third entry, show how many heavy parcels were in the batch.
Starting a new batch must clear both counts.
Assume the operator enters positive whole numbers.


## Design before building

In your notes, name your input, your two counters and your output.
Sketch the order of actions.
Which count must change for every parcel?
Which count changes only sometimes?
Choose a loop and explain why it fits this brief.


## Build your desk

Select **Parcel**.
The starter gives you a flag script.
Build your design beneath it.
You can revisit the ticket desk for a decision and the passenger counter for a reset.
If you need a hint, ask for one and note what it helped you do.


## Hand over to a tester

1. Predict the heavy total for the batch **9, 10, 11**.
Run it.
Record the output and how many questions appeared.

2. Restart. Try **1, 2, 3**.
Record the output.
Why does this second run matter?

3. Invent another batch that would catch a mistake.
Write your expected result before entering it.

4. Ask a partner to use the desk.
Fix an error or improve something the operator sees.
Record the change and rerun one earlier test.
Keep your plan, test notes and final project together.


## Extra challenge

Let the operator choose a batch size from 1 to 5 and ask again until it is valid.
Use whole-number inputs.
Record tests for 0, 1, 5 and 6, and justify your condition.
