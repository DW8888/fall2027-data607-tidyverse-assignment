# ==========================================
# Project: AI Adoption and Developer Attitudes
# Dataset: 2025 Stack Overflow Developer Survey
#          https://survey.stackoverflow.co/
#          (Open Database License, ODbL)
# Course: DATA 607
# Author: Yalda Azamee
#
# Packages / functions demonstrated:
#   readr::read_csv(), dplyr::select(), dplyr::glimpse(), dplyr::count(),
#   dplyr::mutate(), dplyr::filter(), ggplot2::geom_col()
# ==========================================

# The full survey file (results.CSV, about 141 MB) is too large for GitHub.
# ai_survey_subset.csv keeps all 49,191 responses but only the four
# AI-related columns used in this vignette:
#   AISelect - Do you currently use AI tools in your development process?
#   AISent   - How favorable is your stance on using AI tools?
#   AIAcc    - How much do you trust the accuracy of AI tool output?
#   AIThreat - Do you believe AI is a threat to your current job?

# 1. Load Tidyverse
# library(tidyverse) loads readr, dplyr, ggplot2 and the other core packages.

library(tidyverse)

# 2. Import the dataset
# read_csv() (readr) reads the CSV file. ai_survey_subset.csv is stored in
# this repository next to this script, so the script runs as soon as the
# repository is cloned or downloaded.

ai_data <- read_csv("ai_survey_subset.csv", show_col_types = FALSE)

# 3. Select AI-related variables
# select() (dplyr) keeps only the columns we need for the analysis.

ai_focus <- ai_data %>%
  select(AISelect, AISent, AIAcc, AIThreat)

# 4. Explore the selected variables
# glimpse() shows the number of rows, the column types and the first values.

glimpse(ai_focus)

# 5. Examine the first six observations

head(ai_focus)

# 6. Count AI adoption responses
# count() groups by AISelect and counts the rows in each group.
# sort = TRUE puts the most common answer first.

ai_adoption <- ai_focus %>%
  count(AISelect, sort = TRUE)

print(ai_adoption)

# 7. Calculate AI adoption percentages
# mutate() adds a new column: each group's share of all responses.

ai_adoption <- ai_focus %>%
  count(AISelect) %>%
  mutate(
    percentage = round(n / sum(n) * 100, 2)
  )

print(ai_adoption)

# 8. Visualize AI adoption
# geom_col() (ggplot2) draws one bar per answer, with the bar height equal to
# the percentage calculated above. The NA bar shows people who skipped the
# question.

ggplot(ai_adoption, aes(x = AISelect, y = percentage)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "AI Adoption Among Developers",
    x = "AI Adoption Frequency",
    y = "Percentage (%)"
  ) +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# 9. Calculate AI adoption percentages without missing responses
# filter() removes respondents who did not answer AISelect, so the
# percentages are based only on people who answered the question.

ai_adoption_clean <- ai_focus %>%
  filter(!is.na(AISelect)) %>%
  count(AISelect, sort = TRUE) %>%
  mutate(
    percentage = round(n / sum(n) * 100, 2)
  )

print(ai_adoption_clean)

# Summary
# Of the 33,720 developers who answered the question, about 47% use AI tools
# daily and about 78% use them at least occasionally. About 16% do not use
# AI tools and do not plan to.
