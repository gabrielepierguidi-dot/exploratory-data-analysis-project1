
# Script for generating Plot 1

setwd("~/exploratory-data-analysis-project1")

source("download_data.R")
df <- load_power_data()

png(filename = "Plot1.png", width = 480, height = 480, units = "px")

hist(df$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)",
     breaks = 12,
     ylim = c(0, 1200))

dev.off()



