## plot6.R
## Motor vehicle PM2.5: Baltimore vs Los Angeles (1999–2008)

## 1. Data fayllarını oxu
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

## 2. Motor vehicle SCC kodları
veh_idx     <- grepl("vehicle", SCC$Short.Name, ignore.case = TRUE)
vehicle_scc <- SCC[veh_idx, "SCC"]

## 3. Yalnız Baltimore və Los Angeles üçün vehicle sətrləri
cities_veh <- NEI[NEI$SCC %in% vehicle_scc &
                    (NEI$fips == "24510" | NEI$fips == "06037"), ]

## 4. İl + şəhər üzrə cəmi emissiya
totals <- aggregate(Emissions ~ year + fips, data = cities_veh, sum)

## 5. fips kodlarını adla əvəz et
totals$fips[totals$fips == "24510"] <- "Baltimore"
totals$fips[totals$fips == "06037"] <- "Los Angeles"

## 6. Qrafik üçün hazırlıq
years <- sort(unique(totals$year))
ylim  <- range(totals$Emissions)

## 7. PNG faylına çək
png("plot6.png", width = 640, height = 480)

## Boş koordinat sistemi – burada həm x, həm y üçün 2 dəyər (interval) veririk
plot(range(years), ylim,
     type = "n",
     xlab = "Year",
     ylab = "Total PM2.5 Emissions",
     main = "Motor Vehicle PM2.5: Baltimore vs Los Angeles")

## Baltimore (mavi xətt)
balt <- totals[totals$fips == "Baltimore", ]
lines(balt$year, balt$Emissions, type = "b", pch = 19, col = "blue")

## Los Angeles (qırmızı xətt)
la <- totals[totals$fips == "Los Angeles", ]
lines(la$year, la$Emissions, type = "b", pch = 19, col = "red")

legend("topright",
       legend = c("Baltimore", "Los Angeles"),
       col    = c("blue", "red"),
       pch    = 19,
       lty    = 1)

dev.off()
