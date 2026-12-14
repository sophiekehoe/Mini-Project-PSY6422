#Loading in the necessary packages and the raw data
library(tidyverse)
library(data.table)
rawdata <- fread("student-mat.csv")
#Making the raw data into a tibble and inspecting it.
raw_tibble <- as_tibble(rawdata)
head(raw_tibble)
str(raw_tibble)
dim(raw_tibble)
summary(raw_tibble)
#Checking for duplicates, none were found
duplicated(raw_tibble)
#Creating a smaller data set, selecting only the relevant variables and inspecting it
clean_data <- raw_tibble %>% 
  select(absences, Walc)
head(clean_data)
str(clean_data)
#Checking for missing values, there is none.
colSums(is.na(clean_data))
#Summarising the clean data
summary(clean_data)
table(clean_data$Walc)
table(clean_data$absences)
#check for invalid values, there is none
sum(clean_data$Walc < 1 | clean_data$Walc > 5, na.rm = TRUE)
sum(clean_data$absences < 0, na.rm = TRUE)



#Now the data has been cleaned and inspected, its time for the visualisation. 
#I want to create a box plot to answer my research question, so I need to convert 'Walc' into a factor rather than a numeric variable. 
clean_data$Walc <- as.factor(clean_data$Walc)
#Plotting my visualisation
ggplot(data = clean_data, aes(x = Walc, y = absences, fill = Walc))+
  geom_boxplot()+
  labs(title = "School Absences by the Level of Weekend Alcohol Consumption", x = "Weekend Alcohol Consumption (1-5)", y = "Number of school absences")
