# 04 Call the Ferry


## Learning intention

I am learning to make one sprite send an event that another sprite responds to.


## Success criteria

- The ferry waits at its start until the clerk is clicked.
- One click sends a named message and the ferry responds by moving.
- I can identify the sender, receiver and message, and explain the difference between starting together and communicating.


## Who calls the ferry?

Select **Ferry** and click the flag.
Its starter resets its position.
The clerk must wait for a click before calling the ferry.
Draw an arrow from the sprite sending the message to the sprite receiving it.
Label the arrow **depart**.


## Give the clerk a signal

Select **Clerk**.
Start a new Events script with **when this sprite clicked**.
Under it add **broadcast**, choose **New message** in the menu and name it **depart**.
Click the clerk.
Who is listening yet?


## Make the ferry listen

Select **Ferry**.
Leave its flag script in place.
Make a separate stack:

```blocks
when I receive [depart v]
glide (2) secs to x: (130) y: (-20)
say [Crossing complete!] for (2) seconds
```

Choose the same message in both menus.
Click the flag and wait three seconds without clicking a sprite.
Then click the clerk once. Record what the ferry did before and after the click.
Restart and repeat with a longer wait.
Explain why putting both movements under a green flag would give a different result.


## Extra challenge

Add a return message called arrived. The ferry sends it after the glide and the clerk announces arrival only on receipt. Test by doubling the glide time.
