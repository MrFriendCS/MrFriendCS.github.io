# Title: 2026 Task 1 Part B
# Author: Mr Friend
# Date: 16 Jan 2026

# initialise variables
snowfall: float = -1.0
snowfalls: list[float] = []
snowfallTotal: float = 0.0
measurementCounter: int = 0
dayCounter: int = 0
average: float = 0.0
lostDays: int = 0

# while snowfall measurement is not 0
while snowfall != 0:

    # get valid snowfall measurement
    snowfall = float(input("Enter snowfall (in cm): "))
    
    # check snowfall value
    while snowfall < 0 or snowfall > 60:
        
        # re-enter snowfall measurement
        snowfall = float(input("Try again. Your value must be between 0 and 60: "))

    # if snowfall measurement >= 0.5
    if snowfall >= 0.5:

        # store snowfall measurement
        snowfalls = snowfalls + [snowfall]
        
        # add snowfall measurement to snowfallTotal
        snowfallTotal = snowfallTotal + snowfall
        
        # add 1 to measurement counter
        measurementCounter = measurementCounter + 1    

    # if snowfall measurement is not equal to 0
    if snowfall != 0:    
    
        # add 1 to dayCounter
        dayCounter = dayCounter + 1

# calculate the average of all the stored snowfall measurements
average = snowfallTotal / measurementCounter    

# store the average to 2 decimal places
average = round(average, 2)

# if snowfallTotal >= 10 and dayCounter >=5
if snowfallTotal >= 10 and dayCounter >=5:
    
    # calculate lost days
    lostDays = dayCounter - measurementCounter
    
    # Yes: display analysis output
    print("\nThe number of days snowfall lasted was: " + str(dayCounter))
    print(str(lostDays) + " days were not included in the calculations")
    print("The " + str(measurementCounter) + " stored measurements were as follows:")
    
    # loop for each store snowfall measurement
    for index in range(len(snowfalls)):
        print(snowfalls[index])

    print("The average of the stored measurements is: " + str(average))

else:
    
    # No: display "Not enough data for analysis"
    print("\nNot enough data for analysis")
