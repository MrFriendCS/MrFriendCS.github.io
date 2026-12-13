# Title: N5 SDD Santa List Part 2
# Author: Mr Friend
# Date: 13 Dec 2026

# Get extra code
import random

# Initialise variables and data structures
noOfKids: int = 0
name: str = ""
behaviour: str = ""
giftNo: int = 0
gift: str = ""
naughty: int = 0

names: list[str] = ["" for index in range(5)]
behaviours: list[str] = ["" for index in range(5)]
gifts: list[str] = ["Fidget toy", "Hula hoop", "Tennis ball", "Teddy"]

# Display header
print("Santa's Gift List")
print("-----------------")
print()

# Get number of children on list
noOfKids = int(input("How many children? "))

# Check number of children is valid
while noOfKids < 1 or noOfKids > 5:
    
    # Error message
    print()
    print("Number of children must be between 1 and 5.")
    
    # Get number of children on list
    noOfKids = int(input("How many children? "))

# Display sub-header
print()
print("Enter the name of each child:")
print()

# Loop for each child - Names
for index in range(noOfKids):
    
    # Get child's name
    name = input("  Name of child " + str(index + 1) + ": ")
    
    # Check child's name is valid
    while len(name) < 3:
        
        # Error message
        print()
        print("  Name must be at least 3 letters long.")
        
        # Get child's name
        name = input("  Name of child " + str(index + 1) + ": ")

    # Add name to array of names
    names[index] = name

# Display sub-header
print()
print("Behaviour:")
print()

# Loop for each child - Behaviours
for index in range(noOfKids):
    
    # Is child nice?
    behaviour = input("  Is " + names[index] + " nice? ")
    
    # Check answer is valid
    while behaviour != "yes" and behaviour != "no":
        
        # Error message
        print()
        print("  The answer must be 'yes' or 'no'.")
    
        # Is child nice?
        behaviour = input("  Is " + names[index] + " nice? ")

    # Add behaviour to array of behaviours
    behaviours[index] = behaviour

# Display sub-header
print()
print("Gifts:")
print()

# Loop for each child - Gifts
for index in range(noOfKids):
    
    # Pick a gift
    if behaviours[index] == 'yes':
        
        # Pick a gift
        giftNo = random.randint(0, len(gifts) - 1)
        
        gift = gifts[giftNo]
    
    else:
        
        # Lump of coal
        gift = "Lump of coal"
        
        # Increment naughty
        naughty = naughty + 1
    
    # Display name and gift of each child
    print("  " + names[index] + " - " + gift)

# Display sub-header
print()
print("Statistics:")
print()

# Display totals
print("  Children: " + str(noOfKids))
print("    Naughty: " + str(naughty))
print("    Nice: " + str(noOfKids - naughty))

# Display footer
print()
print("=================")
