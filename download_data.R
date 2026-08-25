
# --- Helper function for downloading and loading the data ---

download_power_data <- function(dir = "data") {
  
  txt <- file.path(dir, "household_power_consumption.txt")
  
  if (file.exists(txt)) 
    return(txt)
  
  if (!dir.exists(dir)) 
    dir.create(dir)
  
  zip <- file.path(dir, "raw_data.zip")
  download.file("https://d396qusza40orc.cloudfront.net/exdata%2Fdata%2Fhousehold_power_consumption.zip",
                zip, mode = "wb")

  unzip(zip, exdir = dir)
  txt
}

load_power_data <- function(dir = "data") {
  full <- read.table(download_power_data(dir), sep = ";", header = TRUE,
                     na.strings = "?", stringsAsFactors = FALSE)
  
  df <- subset(full, Date %in% c("1/2/2007", "2/2/2007"))
  rm(full)
  
  df$datetime <- strptime(paste(df$Date, df$Time), "%d/%m/%Y %H:%M:%S")
  df$Date <- as.Date(df$Date, "%d/%m/%Y")
  df
}