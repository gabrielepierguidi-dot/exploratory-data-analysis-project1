

# Script for generating Plot 3

setwd("~/exploratory-data-analysis-project1")

source("download_data.R")
df <- load_power_data()

Sys.setlocale("LC_TIME", "C")
days  <- as.Date(df$datetime)
ticks <- as.POSIXct(seq(min(days), max(days) + 1, by = "day"), tz = "")


png(filename = "Plot4.png", width = 480, height = 480, units = "px")

with(df, plot(datetime, Sub_metering_1, type = "l",
              xlab = "", ylab = "Energy sub metering",
              xaxt = "n"))
with(df, lines(datetime, Sub_metering_2, col = "red"))
with(df, lines(datetime, Sub_metering_3, col = "blue"))

legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"), lty = 1)

axis.POSIXct(1, at = ticks, format = "%a")

dev.off()
