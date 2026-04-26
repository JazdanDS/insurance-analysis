library(tidyverse)

insurance <- read.csv("data/insurance_costs.csv")

View(insurance)
glimpse(insurance)
summary(insurance)
dim(insurance)


colSums(is.na(insurance))


cols <- c(
  "sex",
  "region",
  "smoker",
  "chronic_condition",
  "exercise_level",
  "plan_type"
)



for (col in cols) {
  cat("\n---", col, "---\n")
  print(unique(insurance[[col]]))
}

sort(unique(insurance$sex))
sort(unique(insurance$region))
sort(unique(insurance$smoker))
sort(unique(insurance$chronic_condition))
sort(unique(insurance$exercise_level))
sort(unique(insurance$plan_type))


summary(select(insurance, age, bmi, children, prior_accidents,
               prior_claims, annual_checkups, charges))