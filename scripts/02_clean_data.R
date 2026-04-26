library(tidyverse)

insurance_clean <- insurance

insurance_clean <- insurance_clean %>%
  select(-customer_id)

insurance_clean <- insurance_clean %>%
  mutate(
    sex = str_trim(str_to_lower(sex)),
    region = str_trim(str_to_lower(region)),
    smoker = str_trim(str_to_lower(smoker)),
    chronic_condition = str_trim(str_to_lower(chronic_condition)),
    exercise_level = str_trim(str_to_lower(exercise_level)),
    plan_type = str_trim(str_to_lower(plan_type))
  )

insurance_clean <- insurance_clean %>%
  mutate(
    exercise_level = na_if(exercise_level, "")
  )

insurance_clean <- insurance_clean %>%
  mutate(
    exercise_level = ifelse(is.na(exercise_level), "unknown", exercise_level)
  )

insurance_clean <- insurance_clean %>%
  mutate(
    bmi = ifelse(is.na(bmi), median(bmi, na.rm = TRUE), bmi),
    annual_checkups = ifelse(is.na(annual_checkups),
    median(annual_checkups, na.rm = TRUE),
    annual_checkups)
  )

insurance_clean <- insurance_clean %>%
  mutate(
    bmi_category = cut(bmi,
    breaks = c(0, 18.5, 25, 30, Inf),
    labels = c("underweight", "normal", "overweight", "obese"))
  )

insurance_clean <- insurance_clean %>%
  mutate(
    sex = as.factor(sex),
    region = as.factor(region),
    smoker = as.factor(smoker),
    chronic_condition = as.factor(chronic_condition),
    exercise_level = as.factor(exercise_level),
    plan_type = as.factor(plan_type),
    bmi_category = as.factor(bmi_category)
  )

colSums(is.na(insurance_clean))

sort(unique(insurance_clean$region))
sort(unique(insurance_clean$plan_type))
sort(unique(insurance_clean$exercise_level))

glimpse(insurance_clean)
summary(insurance_clean)