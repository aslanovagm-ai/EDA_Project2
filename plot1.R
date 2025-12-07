## plot1.R
## Ümumi ABŞ PM2.5 emissiyalarının illərə görə dəyişməsi

## 1. Datani oxumaq
NEI <- readRDS("summarySCC_PM25.rds")

## 2. İllərə görə toplam emissiya
total_by_year <- aggregate(Emissions ~ year, NEI, sum)

## 3. Qrafik
png("plot1.png", width = 480, height = 480)
plot(
  total_by_year$year,
  total_by_year$Emissions,
  type = "b",
  pch  = 19,
  col  = "blue",
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "Total PM2.5 Emissions in the United States (1999–2008)"
)
dev.off()
