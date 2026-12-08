# In PowerShell its easy to use RegEx, we can use operators -match, -notmatch, -replace, and -split (and switch) + case sensitive variations
# $Matches is an built in automatic hashtable variable in PowerShell that stores the full matched text (at index 0) and any captured subgroups whenever the -match or -notmatch operators evaluate to true.

# Here comes a few examples:

$TheString = "i'm using this string to try out RegEx. Its my number 1 string!"

###### MATCH ######
# Only returns one match, the first found in the string

$TheString -match "regex" # TRUE : Case insensitive match
$TheString -cmatch "regex" # FALSE : Case insensitive match

# To get multiple matches, use the Select-String cmdlet:
$TheString | Select-String -Pattern 'string' -AllMatches | Foreach Matches #Returns all matches of the word string in $TheString

(Get-Command) -match '[GS]et-|Add-' # Returns all Commands that begin with Get, Set and Add

#### Capture Group ####
"firstname.lastname@domain.com" -match "@(.*)" #Returns True
# $Matches contains 0 (zero-based), full match, and 1 is the first captured group within the parantheses
$Matches.1 is "domain.com"

# If we want to be certain that our capture group contains what we expect, we can name the capture group
"firstname.lastname@domain.com" -match "@(?<mygroup>.*)"
# Now we find the result in $Matches.mygroup instead of $Matches.1


###### NOTMATCH ######
# Works as match but negated (inverted)

@("Cat", "Fat", "Hat", "Cut", "Hut") -notmatch "^C" #returns Fat, Hat and Hut, no words beginning with C

if( (Get-Date).DayOfWeek -notmatch "sday$" ){ "It's an sday" } # Returns the string if the day does not end in sday (like monday, friday, saturday and sunday)


###### REPLACE ######
# Now starts the fun...

@("Cat", "Fat", "Hat", "Cut", "Hut") -replace "^[CH]","B" | Sort -Unique #Replaces words beginning with C and H with B and removes duplicates from result array

"abc123!?" -replace '[^a-z]','' #Removes all characters that is NOT letters (a-z), resulting in "abc"

"My name is Mikey" -replace "Mikey|Steve","John" #returns "My name is John"
"My name is Chris" -replace "Mikey|Steve","John" #returns "My name is Chris"

###### SPLIT ######
# Splits strings

"apple, banana;  cherry   date" -split "[,;\s]+" #returns array with clean words without , ; and space

("a1b2c" -split "\d") #returns a, b and c (the numbers are removed because they are they acted as the split points)
