
library(oce)
#library(ncTemplates)
library(ncdf4)

setwd("C:/codasshared/DAtamangementOESD_COPY/Projects/MADCP_NetCDF/CIOOS/tosend/inprocessMTR")

# function file names
source("mtr_nc_edit6BCD.R")
source("asP01.R")

file <- list.files('./1967', pattern = "mtr*...*.odf") # list of ODF files
gf32p01 <- read.csv('GF3 Code Map_final_v2.csv', header = TRUE) # GF3 to BODC mapping
#list of projects for given year, created using ODFmctd_title_program_project.R and manually editing
projectlist <- read.csv('./1967/mooringprojectsh.csv', header = TRUE) 
vessel_codes <- read.csv('Shared_models_vessel_BIO.csv', header = TRUE) # list of ship names and info

for ( f in file ){
  
obj <- read.odf(paste0("./1967/",f))

datanames <- names(obj@data)

#get project, program and location description
index_projectlist <- grep(f, projectlist$File_name, value = FALSE)
obj@metadata$header$CRUISE_HEADER$CRUISE_DESCRIPTION <- projectlist$program[index_projectlist]
obj@metadata$header$CRUISE_HEADER$CRUISE_NAME <- projectlist$project[index_projectlist]
location_description <- projectlist$location_description[index_projectlist]
if (nchar(location_description)==0){
  obj@metadata$header$EVENT_HEADER$EVENT_NUMBER<-gsub("'","",obj@metadata$header$EVENT_HEADER$EVENT_NUMBER)
  location_description <- obj@metadata$header$EVENT_HEADER$EVENT_NUMBER
}
cruise_name <- "mooring deployment" #projectlist$CRUISE_NAME2[index_projectlist]
info_url <- "NA" #projectlist$url[index_projectlist]

#get vessel ices code and NERC url
obj@metadata$header$CRUISE_HEADER$PLATFORM<-gsub("'","",obj@metadata$header$CRUISE_HEADER$PLATFORM)
obj@metadata$header$CRUISE_HEADER$PLATFORM<-gsub("[()]","",obj@metadata$header$CRUISE_HEADER$PLATFORM)

if (charmatch("MTR_NAV", f,nomatch = FALSE)==1)  {obj@metadata$header$CRUISE_HEADER$PLATFORM='Navicula'} 
if (charmatch("MTR_HUD", f,nomatch = FALSE)==1)  {obj@metadata$header$CRUISE_HEADER$PLATFORM='Hudson' }

if (nchar(obj@metadata$header$CRUISE_HEADER$PLATFORM)==0){
  vessel_icescode <- "NA"
  vessel_NERC <- "NA"
  }else{
    index_vessel_codes <- grep(obj@metadata$header$CRUISE_HEADER$PLATFORM, vessel_codes$name, value = FALSE,
                             ignore.case = TRUE, fixed = FALSE)
    vessel_icescode <- vessel_codes$ICES_SHIPC_ship_codes[index_vessel_codes]
    vessel_NERC <- vessel_codes$BODC.Vocabulary[index_vessel_codes]
  }

if (nchar(obj[['type']])==0){
  obj[['type']] <- "temperature sensor"
}

print(obj@metadata$header$CRUISE_HEADER$PLATFORM)
print(f)
obj[['institute']] <- 'DFO BIO'

mtr_nc(obj,location_description,info_url,cruise_name,vessel_icescode,vessel_NERC,f)

}



