# Final Challenge: Temperature effects on Buchnera in soybean aphid (Aphis glycines)
# --------------------------------------------------------------
# Scenario:
#   You’re working in a research lab studying the relationship between temperature 
#   and the symbiotic bacterium *Buchnera aphidicola* in soybean aphids.
#   Your mentor said: “The code is basically done — just import the data 😉”
#   But… is it really?
# --------------------------------------------------------------

# clear working memory
rm(list = ls())


# Load required packages ---------------------------------------
# tidyverse = a set of packages for data wrangling and visualization
# readxl = allows reading Excel (.xlsx) files directly into R
# install.packages("readxl") 
library(tidyverse)
library(readxl)


# 1) Import data -----------------------------------------------
# Here we read in the Excel dataset containing qPCR data for 160 samples.
# Instruction: Fill in the path of the dataset you want to import
qpcr <- read_excel("") # modify this line


# 2) Peek at your data -----------------------------------------
# This opens the dataset in RStudio’s data viewer.
View(qpcr)

# Questions
# Note anything you noticed
# Take a few seconds to scroll around and look for:
#   - Missing or weird values?
#   - “notes” telling you to remove some data?
#   - Inconsistent capitalization in temperature names?


# 3) Clean up data (Step 1) ------------------------------------
# We only want data from soybean aphids.
# (Sometimes other species or bad samples sneak in!)
# Instruction: Fill in the name of the species you want to analyse
# Hint: Activity2 Step 8

qpcr_modified <- qpcr |> 
  filter(species == "") # modify this line

View(qpcr)   # How many rows are in the original dataset?
View(qpcr_modified)   # How many rows remain after filtering? 

# Questions
# What are the difference between the qpcr and qpcr_modified data?


# 4) Calculate ΔCt values ---------------------------------------
# ΔCt = Ct_target - Ct_ref (calculated in the simplest form for this R practice)
# This normalizes Buchnera abundance by reference gene expression.
# Lower ΔCt = more Buchnera (the target amplifies earlier)
# Instruction: Fill in the equation to calculate ΔCt values
# Hint: Activity2 Step 6

qpcr_modified2 <- qpcr_modified |>  
  mutate(delta_Ct = ) # modify this line

# Questions
# Do you have delta_Ct column with valid number now?

# 5) First plot: What do you see? -------------------------------
# Let’s visualize ΔCt by temperature treatment.
# Expect this to look messy at first (why?).
initial_plot <- ggplot(data = qpcr_modified2, aes(x = temp_treatment, y = delta_Ct)) +
  geom_boxplot() + 
  geom_point()
print(initial_plot)

# ❓ Questions 
# - Do you notice multiple boxes for “High” or “high”? Why?
# - inspect your dataset with View()
# - What does that tell you about your data formatting?



# 6) Clean up data (Step 2) ------------------------------------
# Standardize all temperature labels to uppercase (“LOW”, “MID”, “HIGH”)
# so R knows they are the same category.
# Instruction: use a function to convert temperature labels to uppercase

qpcr_modified3 <- qpcr_modified2 |>  
  mutate(temp_treatment = toupper(temp_treatment))

# ❓ Questions 
# - Can you write down what does the code do?
# -  Hint: run ?toupper() on cosole


# 7) Plot again: Better? ----------------------------------------
# Now let’s check if the cleaning worked.
second_plot <- ggplot(data = qpcr_modified3, aes(x = temp_treatment, y = delta_Ct)) +
  geom_boxplot() + 
  geom_jitter(width = 0.15, alpha = 0.6)
print(second_plot)

# ❓ Questions:
# - Does R now group each treatment group together?
# - Is the pattern clearer? 
# - Which treatment looks like it has the lowest and highest ΔCt (most Buchnera)?


# 8) Nicer final plot -------------------------------------------
# Let’s make a publication-style figure.
final_plot <- ggplot(qpcr_modified3, aes(
  x = factor(temp_treatment, levels = c("LOW", "MID", "HIGH")), 
  y = delta_Ct, fill = temp_treatment)) +
  geom_boxplot(alpha = 0.7, outlier.shape = NA) +    # smoother boxes
  geom_jitter(width = 0.15, size = 2, alpha = 0.6) + # individual points
  scale_fill_brewer(palette = "Set2") +              # nice colors
  theme_minimal(base_size = 14) +                    # clean look
  labs(
    title = "Effect of Temperature on Buchnera Abundance in Soybean Aphids",
    x = "Temperature Treatment",
    y = expression(Delta~Ct~"(lower = more Buchnera)")
  ) +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text = element_text(color = "black"),
    panel.grid.minor = element_blank()
  )

final_plot


# ❓ Questions:
# - How does ΔCt change with temperature?
# - Which temperature appears to have the lowest Buchnera abundance?
# - Does the pattern match your biological expectations?


# 9) Summarize data numerically --------------------------------
# Let’s also look at the mean ± SD (standard deviation) ΔCt for each treatment.
# (Good practice to report both visuals and summary statistics.)

summary_tbl <- qpcr_modified3 %>%
  group_by(temp_treatment) %>%
  summarize(
    n = n(),                             # how many samples per group
    mean_dCt = mean(delta_Ct, na.rm = TRUE),
    sd_dCt = sd(delta_Ct, na.rm = TRUE)
  )

summary_tbl

# ❓ Questions:
# - Which group has the lowest and highest mean ΔCt? 
# - What does that mean biologically about Buchnera abundance?
# - Do your numeric results agree with your plot?

# --------------------------------------------------------------
# 🧠 Final Interpretation
# Write a few sentences as your takeaway:
# Example: "At the high/mid/low temperature, ΔCt was XXX — suggesting Buchnera abundance decreases at XXX temperatures."
# --------------------------------------------------------------

# 
#
#


# 10) Bonus challenge

# might add something
