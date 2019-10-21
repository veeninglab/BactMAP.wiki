
In general, a typical BactMAP workflow follows three steps:

**Data Import** :arrow_right: **Combining Data** :arrow_right: **Plotting**

Optionally, this will be followed by a last step, **custom analysis**.

---------------------

### Data Import

You can find information on all the import methods [here](Importing-Data-Using-bactMAP).

### Combining Data

If you import data from multiple programs or want to connect multiple fluorescent channels or experimental conditions, you need to connect the data to each other. You can find the methods for connecting data sets under *Data Import & Conversion*:

1. [Adding spot or object information to segmentation data](Connecting-Spots-and-Objects-to-Cells).
2. [Combine conditions and/or channels](Combining-dataframes)
3. [Add TIFF information to segmentations](extr_Original)

### Plotting

To get to know the plotting options within BactMAP, check out the [plotting overview](Overview-of-Plot-Functions).

### Custom Analysis

BactMAP aims to put your data in such a format, that it is possible to do your own custom analysis in R from here (or in another program of choice). Check out the [tutorial on custom analysis](Custom-Analysis) and read through the *Utilities* (see the Side Bar on the right). If you want to continue in another program, find [here](Saving-Data) how to save your data.

### Example Workflows

If you are running the same analysis multiple times, it can be helpful to automate the process. Download the example scripts below of typical workflows:

<<<<<<< HEAD
1. [Import from Oufti :arrow_right: Plot Overview with createPlotlist :arrow_right: Save all plots seperately](Example1.R)
=======
1. [Import from Oufti :arrow_right: Plot Overview with createPlotlist :arrow_right: Save all plots]()
>>>>>>> 07dc6a822985b29db35a93a65ff5f277f8507835
2. [Open .Rda files from different conditions :arrow_right: Combine the files :arrow_right: Plot Distributions]()
3. [Import timelapse from SuperSegger :arrow_right: Plot all Seperate Kymographs :arrow_right: Save Data]()

------------

[Do you have a workflow in a typical order? We are working on a Shiny add-in so you can work through BactMAP without typing any commands. Let us know which functions you would like to see in such an app!](mailto:veeninglab@gmail.com?subject=BactMAP%Shiny%app%suggestions)
