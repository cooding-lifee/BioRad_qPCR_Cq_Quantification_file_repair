
setwd("/Users/anikdas/MYSPACE/THESIS/qPCR data/Code & Plots/Tinkering/")
#loading the libraries:
library(readxl)
library(zip)
library(stringr)

#loading the file
#paste the path of your raw BioRad Cq quantification file here:
file <- "pde retina set 3 -  Quantification Cq Results.xlsx"

# excel_sheets(file)#gives an error "Couldn't find '_rels/.rels'"



#Some regex operations to extract the name of the Biorad file
#this name is then used to contsruct the name of the new repaired
#file that we will construct

name_of_file <- str_extract(file, "^.*?(?=\\s*-)")
repaired_file_name <- paste0(name_of_file,"_new_Quantification Cq Results.xlsx")
repaired_file_name



#Creating a temporary extraction directory
temp_dir <- tempfile()
dir.create(temp_dir)


#Extracting original workbook
unzip(file, exdir = temp_dir)

#Inspect extracted files:
# list.files(temp_dir, recursive = TRUE)

#create a new directory for the repaired workbook:
repair_dir <- tempfile()
dir.create(repair_dir)

#Get extracted filenames:
old_files <- list.files(temp_dir, full.names = TRUE)


#Reconstruct correct paths

for (f in old_files){
  old_name <- basename(f)
  #Replace backslash with forward slashes
  new_name <- gsub("\\\\","/", old_name)
  #Correct capitalization
  new_name <- sub("^\\[content_types\\]\\.xml$",
                  "[Content_Types].xml",
                  new_name)
  
  new_name <- sub("sharedstrings\\.xml$",
                  "sharedStrings.xml",
                  new_name)
  
  #construct destination path
  new_path <- file.path(repair_dir, new_name)
  
  #create necessary directories
  dir.create(
    dirname(new_path), recursive= TRUE,
    showWarnings = FALSE
  )
  
  #copy the file
  file.copy(f,new_path)
}
#Checking if reconstruction process succeeded:
if (!file.exists(file.path(repair_dir, "xl", "workbook.xml"))) {
  stop("Workbook reconstruction failed!")
}




repair_file <- file.path(getwd(), repaired_file_name)


# Get relative file paths
files_to_zip <- list.files(
  repair_dir,
  recursive = TRUE,
  all.files = TRUE,
  full.names = FALSE
)

# Rebuild, preserving directory structure
zip::zipr(
  zipfile = repair_file,
  files = files_to_zip,
  root = repair_dir,
  mode = "mirror"
)



utils::unzip(repair_file, list = TRUE)
excel_sheets(repair_file)

file.exists(repair_file)


#Visualizing the repaired file:
data <- read_excel(repair_file, sheet = 1)
head(data)

