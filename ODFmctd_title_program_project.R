# write a csv file with CRUISE_DESCRIPTION and CRUISE_NAME  from the ODF Cruise Header
# Review and edit this file with correct info before writing ODF to NetCDF

library(oce)
# library(ncTemplates)
# library(ncdf4)

setwd("C:/codasshared/DAtamangementOESD_COPY/Projects/MADCP_NetCDF/CIOOS/tosend/inprocessMTR/newfiles")

file <- list.files('.', pattern = "MTR*...*.ODF")
#file <- list.files('.', pattern = "mtr*...*.odf")

for ( f in file ){
obj <- read.odf(f)
cruisedetials1 <- obj@metadata$header$CRUISE_HEADER$CRUISE_DESCRIPTION
#cruisedetials2 <- obj@metadata$header$CRUISE_HEADER$CRUISE_NAME
cruisedetials2 <- obj@metadata$header$EVENT_HEADER$EVENT_COMMENTS_1
mp <- data.frame(cruisedetials1, cruisedetials2,f)
write.table(mp, file = "mooringprojects3.csv", append = TRUE, sep = ",",
            row.names = FALSE,
            col.names = FALSE)
}

mpall <- read.csv('mooringprojects3.csv', header = FALSE)
names(mpall) <- c("CRUISE_DESCRIPTION","CRUISE_NAME","File_name")
write.table(mpall, file = "mooringprojectsh3.csv", append = FALSE, sep = ",",
            row.names = FALSE,col.names = TRUE)

