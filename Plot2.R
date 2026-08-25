
# Script for generating Plot 2

setwd("~/exploratory-data-analysis-project1")

source("download_data.R")
df <- load_power_data()

Sys.setlocale("LC_TIME", "C")
days  <- as.Date(df$datetime)
ticks <- as.POSIXct(seq(min(days), max(days) + 1, by = "day"), tz = "")


png(filename = "Plot2.png", width = 480, height = 480, units = "px")

with(df, plot(datetime, Global_active_power, type = "l",
                 xlab = "", ylab = "Global Active Power (kilowatts)",
                 xaxt = "n"))

axis.POSIXct(1, at = ticks, format = "%a")

dev.off()
