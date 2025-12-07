## plot5.R
## Baltimore City-də motor vehicle (ON-ROAD) mənbələrindən PM2.5 emissiyası

## 1. Datani oxumaq
NEI <- readRDS("summarySCC_PM25.rds")

## 2. Baltimore + ON-ROAD (motor vehicle sources)
bal_motor <- subset(NEI, fips == "24510" & type == "ON-ROAD")

## 3. İllərə görə toplam emissiya
bal_motor_year <- aggregate(Emissions ~ year, bal_motor, sum)

## 4. Qrafik
png("plot5.png", width = 480, height = 480)
plot(
  bal_motor_year$year,
  bal_motor_year$Emissions,
  type = "b",
  pch  = 19,
  col  = "darkgreen",
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "Motor Vehicle PM2.5 Emissions in Baltimore City"
)
dev.off()
