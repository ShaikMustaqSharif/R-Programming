
# Create data
names <- c("siri", "mahi", "chiru")
age <- c(23, 24, 25)
marks <- c(88, 78, 25)

# Combine into a data frame
df <- data.frame(names, age, marks)

# Mean
mean_age <- mean(df$age)
print(paste("Mean of age:", mean_age))

# Median
median_age <- median(df$age)
print(paste("Median of age:", median_age))

# Mode (custom function, since R has no built-in statistical mode)
getmode <- function(v) {
  uniqv <- unique(v)
  uniqv[which.max(tabulate(match(v, uniqv)))]
}
mode_age <- getmode(df$age)
print(paste("Mode of age:", mode_age))


write.csv(df, "datafr.csv", row.names = FALSE)
