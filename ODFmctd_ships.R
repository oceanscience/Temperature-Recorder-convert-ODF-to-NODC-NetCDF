# write a csv file with CRUISE_DESCRIPTION and CRUISE_NAME  from the ODF Cruise Header
# Review and edit this file with correct info before writing ODF to NetCDF

library(oce)
# library(ncTemplates)
# library(ncdf4)

setwd("C:/codasshared/DAtamangementOESD_COPY/Projects/MADCP_NetCDF/CIOOS/tosend/inprocessMTR/2002TR")

file <- list.files('.', pattern = "MTR*...*.ODF")
#file <- list.files('.', pattern = "mctd*...*.odf")

for ( f in file ){
obj <- read.odf(f)
cruisedetials1 <- obj@metadata$header$CRUISE_HEADER$PLATFORM
mp <- data.frame(cruisedetials1,f)
write.table(mp, file = "mooringships.csv", append = TRUE, sep = ",",
            row.names = FALSE,
            col.names = FALSE)
}

