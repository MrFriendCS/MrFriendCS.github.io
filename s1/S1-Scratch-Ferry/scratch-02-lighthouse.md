# 02 Lighthouse

While the ferry sails between Ardmhor and Eriskay, make the lighthouse light complete five cycles.
Give the light a two-second pause at the end of each cycle.

## Learning intentions

- I am learning to animate a sprite by changing its costume at regular intervals.
- I am learning to use a count-controlled loop to repeat a sequence a set number of times.

## Success criteria

- I can make the light move through all six costumes in order and return to its starting costume.
- I can use a loop to run four complete cycles, with a half-second wait before each costume change and a two-second pause after each cycle.
- I can test my script by counting the cycles and checking that the light stops on its starting costume after the fourth cycle.

## Explore the starter project

1. Open the starter project and click the green flag.
Watch the light as the ferry sets off.
How many times does the light change?

2. Select the **Lamp** sprite beneath the stage.
Open the **Costumes** tab and look at the six costumes from top to bottom.
Scratch uses this order when it runs a `next costume` block.

3. Open the **Code** tab. Find the script that starts with the green flag.
It switches to the first costume, **Lamp**, waits half a second and changes costume once.

## Build and test one cycle

1. Keep the starter script. The `wait (0.5) seconds` and `next costume` blocks form a pair.
Right-click the wait block and choose **Duplicate** to copy both blocks.
Snap the copy underneath.

2. Add more pairs until you have **six pairs altogether**, including the starter pair.
Each pair should wait first and then change costume.

3. Click the green flag and watch the light.
On the sixth change, it should return to **Lamp**.
That is one complete cycle.

## Repeat the cycle four times

1. Find the `repeat` block in **Control**.
Wrap it around all six pairs and set its count to **4**.
Keep `switch costume to [Lamp]` above the loop so the light starts in the same place each time you click the flag.

2. Put a `wait (2) seconds` block **inside the loop**, just below the sixth `next costume` block.
This gives the light one longer pause each time it finishes a cycle.

3. Click the green flag.
Count one cycle each time the light returns to **Lamp**.
Check that it pauses there, completes exactly four cycles and stays on **Lamp** at the end.
Save your project.

## Stretch challenge

Can you produce the same light pattern using **two repeat loops** and **only one** `next costume` **block**?

Look for the pair of instructions that appears six times.
Try putting one loop inside the other.
Decide which loop should contain the half-second wait and where the two-second pause belongs.
Run your script again and check it against the same success criteria.