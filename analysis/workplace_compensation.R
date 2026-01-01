# -----------------------------------------
# Workplace Compensation and Risk Analysis
# Author: Abiola David Azeez
# Description: Exploratory and analytical
# assessment of workforce compensation
# -----------------------------------------




#install.packages(c("dplyr", "ggplot2", "psych"))
#install.packages("e1071")
#library(e1071)
#library(dplyr)
#library(ggplot2)
#library(psych)




###################################################OPEN AND STRUCTURE FILE
#data<- read.csv("Data.csv")
#data<- read.csv("Data.csv",quote= "")

#remove quotes
data <- read.csv("../data/Data.csv", quote = "")



#check data
str(data)
head(data)

# Remove the leading quote from X.(ID & Benfits) and convert to integer
data$ID <- as.integer(sub('^"', '', data$X.ID))
data$Benefits <- as.integer(sub('"$', '', data$X.Benefits.))

#delete old ID AND Benefit column
data$X.ID <- NULL
data$X.Benefits. <- NULL

#check data again
str(data)
head(data)

#Rearrange data
data <- data[, c("ID", "Name", "Age", "Gender",
                 "Department", "Salary", "Experience", "Benefits")]
head(data)






############################################CHECK AND CORRECT MISSPELLINGS

#TRIM WHITE SPACE
data$Gender <- trimws(data$Gender)
data$Department <- trimws(data$Department)

# CONVERT GENDER/DEPARTMENT TO LOWERCASE
data$Gender <- tolower(data$Gender)
data$Department <- tolower(data$Department)

#CHECK FOR MISSPELLINGS
unique(data$Gender)
unique(data$Department)

#CORRECT MISSPELLINGS
data$Gender[data$Gender %in% c("femle", "female")] <- "female"
data$Gender[data$Gender %in% c("mal", "mle", "male")] <- "male"
data$Gender[data$Gender == ""] <- NA

data$Department[data$Department == "enginering"] <- "engineering"
data$Department[data$Department == "sals"]       <- "sales"
data$Department[data$Department == "markting"]   <- "marketing"

#CHECK AGAIN
unique(data$Gender)
unique(data$Department)







##############################################CHECK COLUMN FOR NULL VALUES

#checkif any row has missing values
colSums(is.na(data))

#identify column with missing values
data[!complete.cases(data), ]

#remove rows with missing values
data <- na.omit(data)

#CHECK AGAIN
colSums(is.na(data))







###################################################DESCRIPTIVE STATISTICS

#SUMMARY STATISTICS FOR SALARY AND BENEFIT
summary(data$Salary)
sd(data$Salary)

summary(data$Benefits)
sd(data$Benefits)

#############################TEST FOR SKEWNESS
skewness(data$Salary)
skewness(data$Benefits)








#######################HISTOGRAM AND DENSITY PLOT OF SALARY AND EXPERIENCE
hist(data$Salary,
     main="Salary Distribution",
     freq = FALSE,
     xlab="Salary",
     col="lightblue",
     border="white")
lines(density(data$Salary), col = "red", lwd = 2)

hist(data$Benefits,
     main="Benefits Distribution",
     freq = FALSE,
     xlab="Benefits",
     col="lightgreen",
     border="white")
lines(density(data$Benefits), col = "red", lwd = 2)







###########################################BOXPLOT OF SALARY AND BENEFITS
boxplot(data$Salary,
        main = "Boxplot of Salary",
        ylab = "Salary",
        col = "lightblue")

boxplot(data$Benefits,
        main = "Boxplot of Benefits",
        ylab = "Benefits",
        col = "lightgreen")





####################################3#######################NORMALITY TEST
shapiro.test(data$Salary)
shapiro.test(data$Benefits)






###############################CALCULATE 95% RANGE FOR SALARY AND BENEFITS
sal_mean <- mean(data$Salary)
sal_sd   <- sd(data$Salary)

sal_lower <- sal_mean - 2 * sal_sd
sal_upper <- sal_mean + 2 * sal_sd
c(sal_lower, sal_upper)

ben_mean <- mean(data$Benefits)
ben_sd   <- sd(data$Benefits)

ben_lower <- ben_mean - 2 * ben_sd
ben_upper <- ben_mean + 2 * ben_sd
c(ben_lower, ben_upper)






#########################################################OUTLIER DETECTION

# Salary IQR calculations
Q1_salary <- quantile(data$Salary, 0.25)
Q3_salary <- quantile(data$Salary, 0.75)
IQR_salary <- Q3_salary - Q1_salary

lower_salary <- Q1_salary - 1.5 * IQR_salary
upper_salary <- Q3_salary + 1.5 * IQR_salary

salary_outliers <- data[
  data$Salary < lower_salary | data$Salary > upper_salary, ]
salary_outliers

#Benefits IQR calculations
Q1_ben <- quantile(data$Benefits, 0.25)
Q3_ben <- quantile(data$Benefits, 0.75)
IQR_ben <- Q3_ben - Q1_ben

lower_ben <- Q1_ben - 1.5 * IQR_ben
upper_ben <- Q3_ben + 1.5 * IQR_ben

benefits_outliers <- data[
  data$Benefits < lower_ben | data$Benefits > upper_ben, ]
benefits_outliers






#####################################################CORRELATION ANALYSIS

#check for correlation between salary experince and departments
cor_chk <- cor(data[, c("Salary", "Experience", "Benefits")])
cor_chk







#####################################################SCATTERPLOT ANALYSIS

#Scatter plot of Salary Vs Experience
plot(data$Experience, data$Salary,
     main="Salary vs Experience",
     xlab="Experience (Years)",
     ylab="Salary")
abline(lm(Salary ~ Experience, data=data), col="red", lwd=2)



#########Scatter plot of Benefits Vs Experience
plot(data$Experience, data$Benefits,
     main = "Benefits vs Experience",
     xlab = "Experience (Years)",
     ylab = "Benefits",
     pch = 19, col = "darkgreen")

abline(lm(Benefits ~ Experience, data = data), col = "red", lwd = 2)



#################Scatter plot of Salary Vs Benefits
plot(data$Benefits, data$Salary,
     main = "Salary vs Benefits",
     xlab = "Benefits",
     ylab = "Salary",
     pch = 19, col = "purple")

abline(lm(Salary ~ Benefits, data = data), col = "red", lwd = 2)



##################################SCATTERPLOT MATRIX
pairs(data[, c("Salary", "Experience", "Benefits")],
      main = "Scatterplot Matrix: Salary, Experience, and Benefits",
      pch = 19,
      col = "darkblue")







###########################################CHECK SALARY ACROSS DEPARTMENT

# Create histograms of Salary by Department
departments <- unique(data$Department)

par(mfrow = c(2, 3))   # layout 2 rows, 3 columns (adjust if needed)

for (dept in departments) {
  hist(data$Salary[data$Department == dept],
       main = paste("Salary Distribution -", dept),
       xlab = "Salary",
       col = "lightblue",
       border = "white")
}

aggregate(Salary ~ Department, data, summary)
tapply(data$Salary, data$Department, sd)

#Boxplot of salary by department
par(mfrow = c(1, 1))
boxplot(Salary ~ Department, data=data,
        main="Salary by Department",
        xlab="Department", ylab="Salary",
        col="lightgray")







###################################GENDER REPRESENTATION ACROSS DEPARTMENT

# Bar chart of gender proportions by department
gender_table <- table(data$Department, data$Gender)
prop_gender <- prop.table(gender_table, 1)

barplot(t(prop_gender),
        beside = FALSE,
        col = c("pink", "lightblue"),
        legend = TRUE,
        main = "Proportion of Gender by Department",
        xlab = "Department",
        ylab = "Proportion")


table(data$Department, data$Gender)
prop.table(table(data$Department, data$Gender), 1)




######################################EXPERIENCE LEVEL ACROSS DEPARTMENT

aggregate(Experience ~ Department, data, summary)








######################################################Comparative Analysis
eng_salary <- data$Salary[data$Department == "engineering"]
hr_salary  <- data$Salary[data$Department == "hr"]

#check size of dataset in each department
length(eng_salary)
length(hr_salary)

#Check average salary in each department
mean(eng_salary)
mean(hr_salary)

#CHECK FOR NORMALITY
shapiro.test(eng_salary)
shapiro.test(hr_salary)


#CHECK FOR EQUALITY OF VARIANCE
var.test(eng_salary, hr_salary)


#T test check for variation in salary b
t.test(eng_salary, hr_salary, var.equal = TRUE)






################REGRESSION ANALYSIS: BENEFIT AS A FUNCTION OF EXPERIENCE

model_ben <- lm(Benefits ~ Experience, data = data)
summary(model_ben)






#############################################EMPLOYEE PERFORMANCE SCORE

#COMPUTE REQUIRED VALUES
min_salary <- min(data$Salary)
max_salary <- max(data$Salary)
max_experience <- max(data$Experience)

#COMPUTE PERFORMANCE SCORE
data$Performance_Score <- 
  ((data$Salary - min_salary) / (max_salary - min_salary) * 50) +
  ((data$Experience / max_experience) * 50)

summary(data$Performance_Score)
head(data[, c("Salary", "Experience", "Performance_Score")])






####REGRESSION ANALYSIS: PERFORMANCE AS FUNCTION OF SALARY AND EXPERIENCE

model_perf <- lm(Performance_Score ~ Salary + Experience, data = data)
summary(model_perf)







