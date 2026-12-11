# 05 Count the Passengers


## Learning intention

I am learning to use variables and a condition to decide when boarding ends.


## Success criteria

- My program starts with zero passengers and a capacity of four.
- A yes adds one passenger, a no leaves the count alone, and boarding stops when full.
- I can predict how many more yes answers are needed and prove that restarting clears the count.


## Count a sailing

Four passengers fit on this sailing.
The clerk repeatedly asks whether to board one passenger.
Enter **yes** or **no**.
Only yes adds a passenger.


## Set up the desk

Select **Clerk**.
In Variables choose **Make a Variable** twice.
Call the variables **on board** and **capacity**, for all sprites.
Tick both so you can watch them on the stage.
Under the starter flag, set on board to **0** and capacity to **4**.


## Decide when to stop

1. Add **repeat until** after the two set blocks.
Fit a green equality comparison in its hole.
Compare the two orange variable ovals.

2. Inside the loop, use **ask [Board one passenger? yes/no] and wait**.
Beneath the question, still inside the loop, add an **if**.
Compare the Sensing **answer** with the word **yes**.

3. Inside the if, **change on board by 1**.
After the whole loop, make the clerk say **Sailing full**.
Point out which message is meant to happen only once.


## Take a test sailing

Try **yes, no, yes, yes, yes**.
After the first two answers, record the count and predict how many more yes answers are needed.
Record the final count and whether another question appears.
Click the flag again.
What is the count while the first question waits?


## Extra challenge

Ask for a capacity at the start and store the reply.
For this challenge use positive whole numbers.
Test capacities 1 and 3 without editing any blocks.
Explain why the same loop works for both.
