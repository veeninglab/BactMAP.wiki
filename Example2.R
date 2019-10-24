###Example workflow 2: Combine different datasets
###Renske van Raaphorst, October 2019

######Packages#####
require(bactMAP)

require(ggplot2)


######Preparation

#set working directory

#choose.dir() doesn't work in MacOSx. 
#instead of the code below, type the directory manually (setwd("Path/to/your/directory")) 
#or set your directory in Rstudio (Session --> Set Working Directory --> Choose Directory)

setwd(choose.dir())

#In this workflow, import files from morphometics

##########################################################

##Set variable names. 2 conditions

Con1 <- readline("Name condition 1: ")
        ##Note: you can also directly put your condition name
        ##here instead of using readline()
Con2 <- readline("Name condition 2: ")

##Set pixel correction value

addPixels2um(pixelName="MyObjective")

## import morphometrics files.

## Here, the file picking happens interactively. you can also put the path of the file
## instead of file.choose().

message(paste("Pick morphometrics file for condition", Con1, sep=" "))

Morph1 <- extr_Morphometrics(file.choose(), mag="MyObjective")

message(paste("Pick morphometrics file for condition", Con2, sep=" "))

Morph2 <- extr_Morphometrics(file.choose(), mag="MyObjective")

## Optional: get isbatch files

message(paste("Pick isBatch file for condition", Con1, sep=" "))

is1 <- extr_ISBatch(file.choose(), mag="MyObjective")

message(paste("Pick isBatch file for condition", Con2, sep=" "))

is2 <- extr_ISBatch(file.choose(), mag="MyObjective")

#############################################################

##Connect isbatch to morphometrics files

spotbox1 <- spotsInBox(is1$spotframe, Morph1$mesh)

spotbox2 <- spotsInBox(is2$spotframe, Morph2$mesh)

#############################################################

##Combine the 2 conditions

combo_spots <- combineDataframes(list(spotbox1$spots_relative, spotbox2$spots_relative), listofconditions = list(Con1, Con2))
combo_mesh <- combineDataframes(list(spotbox1$mesh, spotbox2$mesh), list(Con1,Con2))

#############################################################

##Cleanup:
rm(Morph1, Morph2, is1, is2, spotbox1,spotbox2)

##Save:

save(combo_spots$finalframe, file="spots.Rda")

save(combo_mesh$finalframe, file="mesh.Rda")

#############################################################

##Get the single cells in a dataframe

onlyOnePerCell <- combo_mesh$finalframe[,c("max.length", "max.width", "cell", "frame", "condition")]

##Plot the distributions of cell length

cairo_pdf(filename="distr_plot.pdf")

ggplot(onlyOnePerCell,
       aes(x=condition, y=max.length)) +
  geom_violin(trim=FALSE, aes(fill=condition), color=NA) +
  geom_boxplot(width=0.1, outlier.color=NA, color="black", fill=NA, size=1) +
  theme_minimal() +
  theme(legend.position="none") +
  scale_fill_manual(values=c("DM"="turquoise", "WT"="grey"))

dev.off()


