# load packages

library(tidyverse)
library(lubridate)
library(readxl)
library(dplyr)

set.seed(123)

# generate datasets
sample_id <- sprintf("S%03d", 1:80)
head(sample_id)

batch_id <- sprintf("B%03d", sample(1:20, size = 80, replace = TRUE))
head(batch_id)

reaction_type <- sample(c("Esterification", "Oxidation", "Neutralisation", "Polymerisation", "Hydrogenation"), size = 80, replace = TRUE)
head(reaction_type)
table(reaction_type)

operator <- sample(c("Aisha", "Fatima", "Sani", "Ibrahim", "John", "Mary", "David"), size = 80, replace = TRUE)

feedstock_batch <- sprintf("RM%03d", sample(1:15, size = 80, replace = TRUE))


reaction_temperature_c <- round(runif(80, min = 40, max = 180), 1)
reaction_time_min <- round(runif(80, min = 40, max = 240), 1)

pressure_atm <- runif(80, min = 1, max = 10)

catalyst_type <- sample(c("Pd/C", "Pt/C", "Raney Ni", "H2SO4", "NaOH", "Zeolite", "Al2O3"), size = 80, replace = TRUE)

catalyst_loading_pct <- round(runif(80, min = 0.5, max = 5.0), 1)

sample_log <- data.frame(
  Sample_ID = sample_id,
  Batch_ID = batch_id,
  Reaction_Type = reaction_type,
  Operator = operator,
  Feedstock_Batch = feedstock_batch,
  Reaction_Temperature_C = reaction_temperature_c,
  Reaction_Time_min = reaction_time_min,
  Pressure_atm = pressure_atm,
  Catalyst_Type = catalyst_type,
  Catalyst_Loading_Pct = catalyst_loading_pct
)

head(sample_log)
str(sample_log)


# creating the other table of data


instrument <- sample(c("HPLC", "GC-MS"), size = 80, replace = TRUE)

analyst <- sample(c("Bashir", "Samuel", "George", "Musa", "Ramlatu"), size = 80, replace = TRUE)

retention_time_min <- round(runif(80, min = 1, max = 20), 1)

main_peak_area <- runif(80, min = 600000, max = 1200000)
impurity_peak_area <- runif(80, min = 5000, max = 150000)
total_peak_area <- (main_peak_area + impurity_peak_area)

relative_peak_area <- round((main_peak_area / total_peak_area) * 100, 2)

putity_pct <- relative_peak_area

analysis_log <- data.frame(
  Sample_ID = sample_id,
  Analyst = analyst,
  Instrument = instrument,
  Retention_Time_min = retention_time_min,
  Main_Peak_Area = main_peak_area,
  Impurity_Peak_Area = impurity_peak_area,
  Total_Peak_Area = total_peak_area,
  Relative_Peak_Area = relative_peak_area,
  Purity_Pct = putity_pct
)

View(analysis_log)

head(analysis_log)
summarise(analysis_log)
str(analysis_log)

# create a mess to the instruments column

messy_instrument <- which(analysis_log$Instrument == "HPLC")

random_hplc_rows <- sample(messy_instrument, size = 5, replace = FALSE)

analysis_log$Instrument[random_hplc_rows] <- "hplc"
# create a mess to the sample_id column
messy_sample <- sample(1:nrow(sample_log), size = 10, replace = TRUE)

sample_log$Sample_ID[messy_sample] <- paste0(" ", sample_log$Sample_ID[messy_sample], " ")

print(sample_log$Sample_ID)

print(unique(analysis_log$Instrument))
table(analysis_log$Instrument)

# convert all the valuses in instrumnet column to upper
analysis_log$Instrument <- toupper(analysis_log$Instrument)

sample_log$Sample_ID[messy_sample]

class(sample_log[messy_sample, "Sample_ID"])

sample_log$Sample_ID <- str_trim(sample_log$Sample_ID)

# check for duplicate ID
duplicated(sample_log$Sample_ID)
duplicated(sample_log)

sum(duplicated(sample_log$Sample_ID))

# introduce messy data in the purity percentage column
messy_purity <- sample(1:nrow(analysis_log), size = 5, replace = FALSE)

analysis_log$Purity_Pct[messy_purity] <- NA

sum(is.na(analysis_log$Purity_Pct))

analysis_log$Purity_Pct[is.na(analysis_log$Purity_Pct)]

is.na(analysis_log$Purity_Pct)

# fix the row with unknown variable
analysis_log$Purity_Pct[is.na(analysis_log$Purity_Pct)] <- relative_peak_area

# Join the data base on Similar Key that is sample id

names(sample_log)
names(analysis_log)

str(sample_log$Sample_ID)
str(analysis_log$Sample_ID)

duplicated(sample_log$Sample_ID)
duplicated(analysis_log$Sample_ID)

sum(is.na(sample_log$Sample_ID))
sum(is.na(analysis_log$Sample_ID))

left_join(sample_log, analysis_log, key = "Sample_ID")

merged_data <- data.frame(
  left_join(sample_log, analysis_log, by = "Sample_ID")
)

write.csv(analysis_log, "analysis_log.csv")
write.csv(sample_log, "sample_log.csv")
write.csv(merged_data, "sample_analysis_log.csv")

sample_analysis_data <- read_csv("sample_analysis_log.csv")

head(merged_data)
names(merged_data)
dim(merged_data)

str(merged_data)
summary(merged_data)


# lest start our visualisation of the data
ggplot(merged_data, aes(x = Purity_Pct)) +
  geom_histogram(bins = 15, color = "black", alpha = 0.9, fill = "pink") +
  labs(
    title = "Distribution of purity percentage",
    x = "Purity %",
    y = "Count"
  )

# i will create a summary plot for my data
reaction_summary <- merged_data %>%
  group_by(Reaction_Type) %>%
  summarise(
    mean_purity = mean(Purity_Pct)
  )
View(reaction_summary)

ggplot(reaction_summary, aes(x = Reaction_Type, y = mean_purity)) +
  geom_col(fill = "darkgreen", color = "black", alpha = 0.7) +
  labs(
    title = "The plot of reaction type by average",
    x = "Reaction_type",
    y = "Average purity percentage",
  ) +
  theme_minimal()

ggplot(merged_data, aes(x = Reaction_Type, y = Purity_Pct)) +
  geom_boxplot(fill = "orange") +
  labs(
    title = "The spread of the reaction type",
    x = "Reaction type",
    y = "Purity percentage"
  ) +
  theme_classic()

# buid a scatter plot to see the relationship between purity and other varaible
ggplot(merged_data, aes(x = Reaction_Temperature_C, y = Purity_Pct)) +
  geom_point(size = 3, color = "brown") +
  labs(
    title = "Relationship between temp and purity",
    x = "Temperature C",
    y = "Purity %"
  ) +
  theme_classic()

ggplot(merged_data, aes(x = Pressure_atm, y = Purity_Pct)) +
  geom_point(size = 3, color = "blue") +
  labs(
    title = "Relationship between pressue and purity",
    x = "Pressure",
    y = "Purity %"
  ) +
  theme_classic()
ggplot(merged_data, aes(x = Catalyst_Type, y = Purity_Pct)) +
  geom_point(size = 3, color = "black") +
  labs(
    title = "Relationship between catalyst and purity",
    x = "Catalyst",
    y = "Purity %"
  ) +
  theme_classic()
ggplot(merged_data, aes(x = Catalyst_Loading_Pct, y = Purity_Pct)) +
  geom_point(size = 3, color = "purple") +
  labs(
    title = "Relationship between catalyst loading pct and purity",
    x = "Catalyst loading pct",
    y = "Purity %"
  ) +
  theme_classic()
ggplot(merged_data, aes(x = Reaction_Time_min, y = Purity_Pct)) +
  geom_point(size = 3, color = "gold") +
  labs(
    title = "Relationship between reaction time and purity",
    x = "reaction time",
    y = "Purity %"
  ) +
  theme_classic()


# lest create a new dataframe of the the numerical cols
numeric_cols <- merged_data %>%
  select(where(is.numeric))

str(numeric_cols)
summary(numeric_cols)
duplicated(numeric_cols)
is.na(numeric_cols)
names(numeric_cols)

correlation_table <- cor(numeric_cols, method = c("pearson"))
print(correlation_table)
