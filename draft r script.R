#load data and packages
library(here)
library(tidyverse)
library(data.table)
rawdata <- fread("student-mat.csv")
raw_tibble <- as_tibble(rawdata)
#Observe first 6 rows
head(raw_tibble)
#Check for duplicates, none were found
duplicated(raw_tibble)
#Creating a smaller data set, selecting the relevent data
clean_data <- raw_tibble %>% 
  select(absences, Walc)
head(clean_data)
#Checking for any missing values, there us none. 
colSums(is.na(clean_data))
#Summarising the clean data
summary(clean_data)
table(clean_data$Walc)
table(clean_data$absences)
#check for invalid values
sum(clean_data$Walc < 1 | clean_data$Walc > 5, na.rm = TRUE)
sum(clean_data$absences < 0, na.rm = TRUE)
#Creating a scatterplot
ggplot(data = clean_data, mapping = aes(x = Walc, y = absences))+
  geom_point()+
  labs(title = "Is there an association between student's school absences and their weekend alcohol consumption?", x = "Weekend Alcohol Consumption", y = "Absences")
#The scatter plot didnt give me the outcome I wanted so I done a boxplot instead.
#I needed to convert the numeric Walc variable into a factor. 
clean_data$Walc <- as.factor(clean_data$Walc)
ggplot(data = clean_data, aes(x = Walc, y = absences, fill = Walc))+
  geom_boxplot()+
  labs(title = "Relationship between students' school absences and their weekend alcohol consumption", x = "Weekend Alcohol Consumption", y = "Students' absences")
