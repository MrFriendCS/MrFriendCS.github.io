# Title: N5 SDD - Result Part 7
# Author: Mr Friend
# Date: 7 Dec 2026

# Initialise variables and data structure
score: int = 0
total: int = 0
average: float = 0.0
grade: str = ""
scores: list[int] = [0 for index in range(3)]

# Display header
print("Test Results")
print("------------")
print()
print("Enter the score:")
print()

# Repeat for each score
for index in range(len(scores)):

    # Get score from keyboard
    score = int(input("  Test " + str(index + 1) +": "))

    # Get valid score
    while score < 0 or score >100:
        
        # Display error message
        print()
        print("  Only scores from 0 to 100 are valid")
        
        # Get score from keyboard
        score = int(input("  Test " + str(index + 1) +": "))

    # Store score
    scores[index] = score

# Display sub-header
print()
print("Results")
print("-------")
print()

# Repeat for each score
for index in range(len(scores)):
    
    print("  Score " + str(index + 1) + ": " + str(scores[index]))

    # Add score to total
    total = total + scores[index]

# Calculate average
average = total / len(scores)

# Round average to 0 dp
average = round(average)

# Calculate grade
if average >= 70:
    grade = "A"
    
elif average >= 60:
    grade = "B"
    
elif average >= 50:
    grade = "C"
    
elif average >= 40:
    grade = "D"
    
else:
    grade = "No Award"

# Display average
print()
print("  Average: " + str(average))

# Display grade
print()
print("  Grade: " + grade)

# Display footer
print("============")
