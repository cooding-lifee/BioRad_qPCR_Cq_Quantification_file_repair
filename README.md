# Repairing BioRad Cq Quantification file for Plotting using R

BioRad Thermal cycler (CFX Opus 96) gives you several files as output after a qPCR run. 
One of those files ends with the name: "....- Quantification Cq Results.xlsx" (it begins with whatever name you chose during setting up the 
reaction in the Thermal cycler.
This file contains the Raw Cq values which are processed using the delta delta Cq method, and then are used for plotting.

But the thing is you need to load and open the file in "R" before u start processing or plotting.

To open .xlsx files, a library is used called "readxl", but it isnt able to read the file.
It gives the following error:
Error: Couldn't find '_rels/.rels' in the input file

A file with .xlsx extension is basically a ZIP archive of .xml files
.rels is basically the relationship file, which tells how each xml file are related to each other and where to find them.

With the help of ChatGPT, i ran some code to see if the underlying structure of the "....- Quantification Cq Results.xlsx" file is fine ?
It wasn't !!!

if u run the code: utils::unzip(file_, list=TRUE)
u will see: "_rels\\.rels", But the readxl package expects "_rels/.rels "


So, the code in "Repair_BioRad_xlsx_files.R" basically attempts to change the underlying names of the files in a way that readxl package of R can read.
Once that is done, the file gets loaded in R easily (using the readxl package) and is ready for downstream processing and plotting.


