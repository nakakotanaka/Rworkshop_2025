# ----------------------------------------------------------
# 🌸 Activity 2 : Getting to Know a Dataset in R
# ----------------------------------------------------------
# Goal:
#   Learn how to open, inspect, and summarize a dataset in R.
#   You’ll also learn how to install and load packages, assign
#   data with a new dataname, and use the pipe |> to connect steps.
# ----------------------------------------------------------

# clear working memory
rm(list = ls())

# 🧰 Step 0. Install and load packages -------------------------
# Packages are like add-ons that give R new tools.
# tidyverse is a collection of packages that help with data handling and plotting.

# 🪄 Install tidyverse (ONLY ONCE per computer):
# Uncomment (remove the #) and run this line if tidyverse isn’t installed yet:
# install.packages("tidyverse")

# 🪄 Load tidyverse (EVERY TIME you open RStudio and want to use it):
library(tidyverse)

# ✅ If you see no red error messages, it worked!
# You’ll now have access to useful functions like filter(), mutate(), and ggplot().


# ----------------------------------------------------------
# Step 1. Meet the iris dataset
# ----------------------------------------------------------
# The iris dataset is built into R, so you don’t need to import any files.
# It includes 150 samples of iris flowers and their measurements.

# Just type its name to print it in the Console (careful — it’s long!):
iris

# Open in spreadsheet view (like Excel)
View(iris)

# ❓ Discussion:
# - How many rows (samples) are there?
# - How many columns (variables)?
# - What do the rows and columns represent?


# ----------------------------------------------------------
# Step 2. Explore the dataset
# ----------------------------------------------------------

# Get a quick statistical summary
summary(iris)

# See what kind of data each column contains
str(iris)

# ❓ Questions:
# - Which columns are numeric?
# - Which one is text (categorical)?
# ----------------------------------------------------------


# ----------------------------------------------------------
# Step 3. Assigning data to a new name
# ----------------------------------------------------------
# You can make a copy or store data under a new name using the assignment arrow <-
# (shortcut: Alt + - on Windows, Option + - on Mac)

my_iris <- iris
View(my_iris)

# ❓ Question:
# What happened to the environment panel?
# Why might it be helpful to create a copy of a dataset before changing it?


# ----------------------------------------------------------
# Step 4. Visualization
# ----------------------------------------------------------
# plot points of sepal length for each species
ggplot(data = my_iris, aes(x = Species, y = Sepal.Length)) +
  geom_jitter() 

# plot boxplot of sepal length for each species
ggplot(data = my_iris, aes(x = Species, y = Sepal.Length)) +
  geom_boxplot() 

# Boxplot view for overall comparison
ggplot(my_iris, aes(x = Species, y = Sepal.Length)) +
  geom_boxplot(aes(color = Species)) +
  geom_jitter(width = 0.1, alpha = 0.6) +
  theme_minimal() +
  labs(
    title = "Iris flower measurements by species",
    x = "Species",
    y = "Sepal length (cm)"
  )

# ❓ Questions:
# - What pattern do you see between species?
#
# - Which species tends to have larger flowers?
#
# - Can you answer the following research question?
#
# - "Which iris species has the longest sepal length?"
#
# ----------------------------------------------------------




# ----------------------------------------------------------
# Step 5. Connect your functions with a pipe (|>)
# ----------------------------------------------------------

# The pipe operator |> (or %>%) connects commands together.
# It works like saying: “Take this data... AND THEN do this next thing.”
# This helps make your code easier to read and write.

# Example 1: You can look at your data in the Viewer
my_iris |> View()        # Take my_iris, and then view it

# Example 2: You can summarize your dataset
my_iris |> summary()     # Take my_iris, and then summarize it

# These two lines above are equivalent to:
View(my_iris)
summary(my_iris)
# The pipe just changes the order so it reads more naturally:
# "Take my_iris, and then ..."

# ----------------------------------------------------------
# Example: Using pipes to chain multiple steps together
# ----------------------------------------------------------

x <- -100      # Step 1: Create a variable 'x' with a value of -100

abs(x)         # Step 2: Take the absolute value of x
               # Result: 100

log(abs(x))    # Step 3: Take the log of the absolute value of x
               # Result: log(100) = 4.60517

# Using a pipe (|>)
x |> abs() |> log()
# Step 4: Do the same thing, but more readably:
#   Take x
#   |> THEN take the absolute value
#   |> THEN take the log
# Result: 4.60517

# 💡 Tip:
# Use Ctrl + Shift + M (Windows) or Cmd + Shift + M (Mac)
# to insert the pipe (|>) quickly in RStudio!

# -------------------------------------------------------------
# Step 6. Create a new column using existing columns
# -------------------------------------------------------------

# Here we add a new column called "Sepal.Ratio"
# This shows how long the sepal is compared to its width
# (a measure of the sepal’s shape or slenderness)

iris_modified <- my_iris |> 
  mutate(Sepal.Ratio = Sepal.Length / Sepal.Width)

# View the new dataset with the added column
View(iris_modified)

# -------------------------------------------------------------
# Step 7. Visualize the Sepal.Ratio across species
# -------------------------------------------------------------

# This plot shows how the sepal shape differs among species.
# Each point represents one flower’s Sepal.Ratio value.

ggplot(data = iris_modified, aes(x = Species, y = Sepal.Ratio)) +
  geom_boxplot(aes(color = Species)) +
  geom_jitter(width = 0.1, alpha = 0.6) +
  theme_minimal() +
  labs(
    title = "Sepal Length-to-Width Ratio in Iris Species",
    x = "Species",
    y = "Sepal Ratio (Length / Width)"
  )

# -------------------------------------------------------------
# ❓ Practice Questions 
# -------------------------------------------------------------
# 1. What is the difference between the my_iris and iris_modified datasets?
# 2. Which species tends to have the largest Sepal.Ratio values? 
#    (Which flowers have longer, more slender sepals?)
# 3. Try creating your own ratio:
#    Petal.ratio = Petal.Length / Petal.Width
#    What does this tell you about the petal shape?
# -------------------------------------------------------------


# -------------------------------------------------------------
# Step 8. Filter your data
# -------------------------------------------------------------

# Now we’ll focus on one species — *Iris versicolor* — 
# to see if there are any patterns in its Sepal.Length and Sepal.Width values.

# The filter() function lets you keep only the rows that meet certain conditions.
# Here, we’ll keep only the rows where Species is "Setosa".

iris_versicolor <- iris_modified |> 
  filter(Species == "versicolor")

# -------------------------------------------------------------
# 🧩 Practice Questions
# -------------------------------------------------------------
# 1. Compare the iris_modified and iris_versicolor datasets. 
#    How are they different in size and content?
# 2. Can you create two more datasets — one for each of the other species?
#    Hint: filter(Species == "setosa") and filter(Species == "virginica")
# -------------------------------------------------------------


# ----------------------------------------------------------
# Step 9. Visualize filtered data
# ----------------------------------------------------------

# Let’s make a scatter plot to explore the relationship 
# between Sepal.Length and Petal.Length in Iris versicolor.

ggplot(data = iris_versicolor, aes(x = Sepal.Length, y = Petal.Length)) +
  geom_point() +
  theme_minimal() +
  labs(
    title = "Relationship between Sepal and Petal Length in Iris versicolor",
    x = "Sepal Length (cm)",
    y = "Petal Length (cm)"
  )

# -------------------------------------------------------------
# ❓ Discussion Questions
# -------------------------------------------------------------
# - What relationship do you see between sepal length and petal length in Iris versicolor?
# - Does petal length tend to increase as sepal length increases?
# - Try making similar plots for setosa and virginica — what changes?
# -------------------------------------------------------------


# -------------------------------------------------------------------------
# End of Exercise 2 — You can now install packages, explore datasets,
# and visualize patterns using ggplot to answer research questions!
# -------------------------------------------------------------------------
