ggplot(insurance_clean, aes(x = charges)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "white") +
  labs(title = "Fördelning av försäkringskostnader",
       x = "Kostnad",
       y = "Antal")
#De flesta betalar ett rimligt pris men det finns extremvärden

ggplot(insurance_clean, aes(x = smoker, y = charges, fill = smoker)) +
  geom_boxplot() +
  labs(title = "Försäkringskostnader: rökare vs icke-rökare",
       x = "Rökning",
       y = "Kostnad")
#Rökare har betydligt högre kostnad än icke-rökare.

ggplot(insurance_clean, aes(x = age, y = charges)) +
  geom_point(alpha = 0.5) +
  geom_smooth(method = "lm", color = "red") +
  labs(title = "Samband mellan ålder och kostnad",
       x = "Ålder",
       y = "Kostnad")
#Det finns samband mellan ålder och kostnad men stor spridning indikerar fler faktorer.

ggplot(insurance_clean, aes(x = bmi_category, y = charges, fill = bmi_category)) +
  geom_boxplot() +
  labs(title = "Kostnader per BMI-kategori",
       x = "BMI-kategori",
       y = "Kostnad")

#BMI-kategorin obese har högst kostnad och man kan se ett samband mellan högt bmi och kostnad.