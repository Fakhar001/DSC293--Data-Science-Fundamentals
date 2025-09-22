# Basic Arithmetic Operations in R----
# Addition
5 + 3 # Addition
# Subtraction
10 - 4
# Multiplication
6 * 7
# Division
20 / 5
# Exponentiation
2 ^ 3
# Modulus
10 %% 3
# Integer Division
10 %/% 3
# Assigning Values to Variables
x <- 10
y <- 5
z <- x + y
z
# Print the result



# Data structures in R----
# Vectors
vec <- c(1, 2, 3, 4, 5)
vec
# Lists
my_list <- list(Name = "John", Age = 30, Scores = c(90, 85, 88))
my_list
# Matrices
mat <- matrix(1:9, nrow = 3, ncol = 3)
mat
# Array
arr <- array(1:12)
arr
arr_3d <- array(1:24, dim = c(2, 3, 4))


# Data Frames in R---- 
# Create a data frame

df <- data.frame(
  Name = c("Alice", "Bob", "Charlie"),
  Age = c(25, 30, 35),
  Score = c(90, 85, 88)
)
# View the data frame
print(df)
# Accessing elements
df$Name # Accessing the 'Name' column
df[1, ] # Accessing the first row
df[, "Score"] # Accessing the 'Score' column
df[2, 3] # Accessing the element in the 2nd row and 3rd column
# Summary statistics
summary(df)
mean(df$Age) # Mean of the 'Age' column
sd(df$Score) # Standard deviation of the 'Score' column




