#===== IMPORTING DATA IN R ========#
# importing a csv file----

library(readr)
hotel_bookings <- read_csv("C:/Users/fakha/Downloads/R_Day2_Datasets/hotel_bookings.csv")
View(hotel_bookings)

# importing using data.table----
library(data.table)
hotel_bookings_dt <- fread("Data/hotel_bookings.csv")
View(hotel_bookings_dt)

# importing a txt file -----

# importing a txt file
library(readr)


drake_lyrics <- read.delim("Data/drake_lyrics.txt", 
                           header=TRUE, quote="\"")
View(drake_lyrics)


# importing an excel file ----
library(readxl)
urbanpop <- read_excel("C:/Users/fakha/Downloads/urbanpop.xlsx")
View(urbanpop) 

# importing a json file----
library(jsonlite)
json_data <- fromJSON("Data/drake_data.json")

# importing HTML data in R----
library(RCurl)
library(XML)

url <- getURL("https://pubchem.ncbi.nlm.nih.gov/compound/19660#section=Chemical-and-Physical-Properties&fullscreen=true")
table <- readHTMLTable(url)
table

# importing data from SPSS----
library(foreign)
spss_data <- read.spss("Data/Gem.sav", 
                       to.data.frame = TRUE)
View(spss_data)

# Webscrapping in R
library(rvest)



# importing data from tsv----
tsv_data <- read.table("Data/sample.tsv", 
                       header = TRUE, sep = "\t")
# solving the issue with columns
# values with "," in "freq.unit.hhtyp.geo.TIME_PERIOD" should be split into multiple columns
library(tidyr)
tsv_data_split <- tsv_data %>%
  separate(`freq.unit.hhtyp.geo.TIME_PERIOD`, 
           into = c("freq", "unit", "hhtyp", "geo", "TIME_PERIOD"), 
           sep = ",", 
           fill = "right")
# remove the time_period column
tsv_data_split <- tsv_data_split %>%
  select(-TIME_PERIOD)
# View the modified tsv data
View(tsv_data_split)


# importing data from GOOGLE SHEETS----
install.packages(googlesheets4)
library(googlesheets4)
# Make sure you have the googlesheets4 package installed and loaded
# Replace with your Google Sheets URL
sheet_url <- "https://docs.google.com/spreadsheets/d/1a2b3c4d5e6f7g8h9i0j1k2l3m4n5o6p7q8r9s0t1u2v3w/edit#gid=0"

# importing data for financial analysis----
install.packages("quantmod")
library(quantmod)

getSymbols("AAPL",
           from = "2025/1/1",
           to = "2025/3/15",
           periodicity = "daily")

importing data from kaggle---- 
library(httr)
library(jsonlite)
library(readr)
#Step-I: API calling and Loading
kaggle_auth=fromJSON("C:/Users/fakha/Downloads/kaggle.json")
username=kaggle_auth$username
key=kaggle_auth$key
# Step-II Encode the authentication
auth_header=paste("Basic",base64_enc(paste(username,key, sep=":"))) # Explain the code
# The above line encodes the username and key in base64 format for authentication
# This is necessary for making API requests to Kaggle, as it requires basic authentication.

# Step-III: Define the dataset
dataset="imdevskp/corona-virus-report"
download_url=paste("https://www.kaggle.com/api/v1/datasets/download/", dataset, sep="")
# Step-IV: API request to download the dataset
response=GET(download_url, add_headers(Authorization=auth_header))
# Step-V: Check if the request was successful
if (status_code(response) == 200) {
  # Step-VI: Save the dataset to a file
  writeBin(content(response, "raw"), "corona-virus-report.zip")
  # Step-VII: Unzip the downloaded file
  unzip("corona-virus-report.zip", exdir = "corona-virus-report")
} else {
  stop("Failed to download dataset. Status code: ", status_code(response))
}
# Step-VIII: Load the dataset into R
corona_data <- read_csv("corona-virus-report/covid_19_clean_complete.csv")
# Step-IX: View the dataset
View(corona_data)