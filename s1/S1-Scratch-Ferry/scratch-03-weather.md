# 03 Changing weather

On the crossing from Ardmhor to Eriskay, the sea starts calm. Make the waves build to a gale and then die down again. A click on the cloud will start the weather sequence.

## Learning intentions

- I am learning how a sprite can send a message that makes the Stage run a script.

- I am learning to use a loop to change backdrops in order and use sound to control the timing.

## Success criteria

- I can identify which sprite sends the `Change weather` message and where the project responds to it.

- I can use one `next backdrop` block in a loop to take the sea from calm to a gale and back to calm.

- I can make each wave sound finish before the backdrop changes again.

## Explore the starter project

1. Open the project and select the **Cloud** sprite.
In the **Code** tab, find the script that broadcasts `Change weather` when you click the cloud.
A broadcast is a message that another script can respond to.

2. Select the **Stage** and open the **Backdrops** tab.
Look through the six backdrops in order.
Which picture shows the worst weather?
Why do you think the choppy sea and gentle ripples appear again after it?

3. Select **Gale** in the backdrop list.
Click the cloud on the stage.
The sea should immediately return to **Pier**, the calm backdrop.

4. With the Stage selected, open **Code**.
Find `when I receive [Change weather]` with `switch backdrop to [Pier]` underneath.
Add your new blocks to this Stage script.

## Make the weather change

1. From **Sound**, snap `set volume to (10) %` below `switch backdrop to [Pier]`.
This sets the starting volume every time you click the cloud.

2. From **Control**, add a `repeat` block underneath and set the count to **6**.

3. Inside the loop, add `next backdrop` from **Looks**.

4. Directly below it, still inside the loop, add `play sound [Ocean Wave] until done` from **Sound**.
Scratch will hold the current backdrop on screen while the wave plays.

5. At the bottom of the loop, add `change volume by (15)`.
Each time the loop runs, this raises the volume for the next sound.

## Test the crossing

Click the cloud once and let the whole sequence finish.
Predict what the sixth change will show before you see it.

| When     | Backdrop you should see |
| ----     | --- |
| Start    | Pier |
| Change 1 | Gentle Ripples |
| Change 2 | Choppy Sea |
| Change 3 | Gale |
| Change 4 | Choppy Sea 2 |
| Change 5 | Gentle Ripples 2 |
| Change 6 | Pier |

If the backdrops flash past, check that the sound block says **until done** and sits inside the loop.
Click the cloud again to check that the sequence starts afresh.
Save your project as evidence of your work.

## Stretch challenge

The sea looks calmer after the gale, but the wave sound keeps getting louder.
Can you make the gale sound loudest and the waves grow quieter on the return to **Pier**?
Look at how many backdrop changes take you to the gale and how many bring you back.
Test by watching the sea and listening with each change.
