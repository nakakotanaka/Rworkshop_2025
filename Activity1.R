# 
# ----------------------------------------------------------
# Goal: Learn how to use RStudio, and run code
# ----------------------------------------------------------

# clear working memory
rm(list = ls())

# 🧭 Step 1. Opening RStudio
# You can type code here and press Ctrl+Enter (Windows) or Cmd+Enter (Mac) to run a line.

# try this simple math code below
1 + 1 + 1
123456 + 456789
# do you see the results in the console?

# 💬 Step 2. Add comments using #
# Comments are ignored by R, but they help humans understand your code.

# Write your name and your major using # below
# Kota Nakasato, Microbiology

# 💬 Step 3. Math in R — Basic Arithmetic and Functions
# ----------------------------------------------------------
# R can be used like a calculator.
# Try running each of these lines (Ctrl + Enter / Cmd + Enter).
# See what R prints back in the Console window.

# ➕ Addition
2 + 3

# ➖ Subtraction
7 - 5

# ✖️ Multiplication
4 * 6

# ➗ Division
12 / 3

# 🧮 Exponents
2 ^ 3       # 2 raised to the power of 3 (2 × 2 × 2 = 8)

# 🔢 Order of operations
2 + 3 * 4   # R follows multiplication before addition
(2 + 3) * 4 # Parentheses change the order

# ----------------------------------------------------------
# 💡 Built-in Math Functions
# R has many math functions you can use directly.

sqrt(16)      # square root
abs(-9)       # absolute value (removes negative sign)
log(10)       # natural log (base e)
log10(100)    # log base 10
exp(2)        # e raised to the power of 2
round(3.14159, 2)  # round to 2 decimal places
ceiling(3.2)  # round up
floor(3.8)    # round down
pi            # built-in constant for π


# ----------------------------------------------------------
# 💬 Combine math with variables
# You can store numbers in objects and reuse them.
# <- (shortcut: Alt + - on Windows, Option + - on Mac)

x <- 10       # assign 10 to x
y <- 3        # assign 3 to y

# what happens to environment panel? (top right)

x + y         # addition
x - y         # subtraction
x * y         # multiplication
x / y         # division
x ^ y         # exponent



# ----------------------------------------------------------
# 🧠 Interactive Practice: Math + Reproducibility
#    Practice with your partner!
# ----------------------------------------------------------

# 1️⃣ Practice with variables
# Create two variables, a and b, and assign any numbers you like.
# Then use R to perform different calculations.
# use <- to assign number to a and b (shortcut: Alt + - on Windows, Option + - on Mac)
a <- 1000000
b <- 2222222

# Try these (and predict the result before running):
a + b
a - b
a * b
a / b
a ^ b

# ❓Question:
# If you change the value of a or b above, what happens to all the results below?
# 💡 This shows how R lets you *reproduce* your calculations instantly —
# you only change the input once!

# ----------------------------------------------------------

# 2️⃣ A real example: calculating the area of a circle
# Formula: area = π × r²
# Let’s say we have a radius of 5 cm.

r <- 5
area <- pi * r^2
area

# ❓ Try changing r to 10. What happens to area?
# 🧩 In R, this is reproducible! Anyone running your script with r = 5 or r = 10
# will get exactly the same result — no calculator errors, no forgotten steps.

# 3️⃣ Why this matters for science
# Imagine you did this calculation by hand in a calculator.
# A week later, you need to do it again with a new radius.
# You’d have to redo all the steps!
# In R, you just change one number and run the script again.
# That’s reproducibility — one of the biggest advantages of using code in research.



# -------------------------------------------------------------------------
# End of Exercise 1 — You can now run code, and do reproducible math in R!
# -------------------------------------------------------------------------




