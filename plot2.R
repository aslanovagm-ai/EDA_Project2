## plot2.R
## Baltimore City üçün ümumi PM2.5 emissiyalarının illərə görə dəyişməsi

## 1. Datani oxumaq
NEI <- readRDS("summarySCC_PM25.rds")

## 2. Yalnız Baltimore City (fips == "24510")
baltimore <- subset(NEI, fips == "24510")

## 3. İllərə görə toplam emissiya
bal_total_by_year <- aggregate(Emissions ~ year, baltimore, sum)

## 4. Qrafik
png("plot2.png", width = 480, height = 480)
plot(
  bal_total_by_year$year,
  bal_total_by_year$Emissions,
  type = "b",
  pch  = 19,
  col  = "purple",
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "Total PM2.5 Emissions in Baltimore City (1999–2008)"
)
dev.off()
