# prime number checker
n = int(input("Enter a number: "))
x = 2
while x < n:
    if n % x == 0:
        print("Not a prime number")
        break
    x += 1
    continue
else:
    print("Is a prime number")

# find max value
x = 0 # global variable

for i in range(5):
    q = int(input("enter your number"))
    if q > x:
        x = q
print("max number is", x)
