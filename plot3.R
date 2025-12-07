## plot3.R
## Baltimore City-də PM2.5 emissiyaları: mənbə növünə görə (type) 1999–2008

## 1. Data fayllarını oxu
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

## 2. Yalnız Baltimore (fips == "24510")
baltimore <- NEI[NEI$fips == "24510", ]

## 3. İl + type üzrə cəmi emissiya
totals <- aggregate(Emissions ~ year + type, data = baltimore, sum)

## 4. Qrafik üçün hazırlıq
types <- unique(totals$type)
cols  <- c("black", "red", "blue", "green")
years <- sort(unique(totals$year))
ylim  <- range(totals$Emissions)

## 5. PNG faylına çək
png("plot3.png", width = 480, height = 480)

# Boş çərçivə
plot(range(years), ylim,
     type = "n",
     xlab = "Year",
     ylab = "Total PM2.5 Emissions",
     main = "Baltimore City PM2.5 by Source Type")

# Hər type üçün ayrıca xətt
for (i in seq_along(types)) {
  tt <- totals[totals$type == types[i], ]
  lines(tt$year, tt$Emissions, type = "b", pch = 19, col = cols[i])
}

legend("topright",
       legend = types,
       col    = cols[seq_along(types)],
       pch    = 19,
       lty    = 1)

dev.off()
