## plot4.R
## ABŞ üzrə coal combustion-related mənbələrdən PM2.5 emissiyası

## 1. Datani oxumaq
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

## 2. Coal combustion mənbələrini tapmaq
## EI.Sector sahəsində "coal" sözünü axtarırıq
coal_scc_rows <- grepl("coal", SCC$EI.Sector, ignore.case = TRUE)
coal_scc_codes <- SCC[coal_scc_rows, "SCC"]

coal_NEI <- NEI[NEI$SCC %in% coal_scc_codes, ]

## 3. İllərə görə toplam emissiya
coal_by_year <- aggregate(Emissions ~ year, coal_NEI, sum)

## 4. Qrafik
png("plot4.png", width = 480, height = 480)
plot(
  coal_by_year$year,
  coal_by_year$Emissions,
  type = "b",
  pch  = 19,
  col  = "darkred",
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (tons)",
  main = "US PM2.5 Emissions from Coal Combustion Sources"
)
dev.off()
