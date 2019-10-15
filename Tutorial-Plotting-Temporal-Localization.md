## Goal of the Tutorial

In this tutorial, we’ll recreate figure 5A-C from our
[preprint](https://www.biorxiv.org/content/10.1101/728782v1). In this figure, we’re investigating the
movement of the replication fork during cell division and compare it’s
localization to the localization of septum-protein FtsZ.  We look at this using kymographs, cell towers and plotting the fluorescence trajectories over one or two spatial dimensions. To do this, we use a movie with DnaX-GFP & FtsZ-RFP in
pneumococcus, imaged every 20 seconds.

In the follow-up of this tutorial, [Custom Analysis](Tutorial-Custom-Analysis-of-Time-Lapses) we’ll investigate the general movement of DnaX over time in a larger
time-lapse analysis.

## Note

Throughout this tutorial, I will use BactMAP, ggplot2-functions and basic R code to not only make the plots, but also adjust them, explore the data and save my datasets and plots. I will also give some motivation for whay I do the analysis the way I do it. If you are just interested in the BactMAP plotting functions, you could skip through to the relevant sections in the content table below.

-----

## Contents

1. [Before Getting Started]()
2. [Data Import]()
3. [Making Kymographs]()
4. [Making Cell Towers]()
5. []

-----




-----


## 4\. Custom analysis

In the 20s-interval movies above you can see that DnaX and FtsZ
colocalize during much of the cell cyle, but FtsZ is appearing at the
new septa at the quarter-positions of the cell earlier than DnaX. After
the start of Z-ring formation, DnaX dissociates from mid-cell and
replication is initiated at the new septa.

However, this observation is primarily based on the 7 cells out of the
20s movie I thought were suitable enough for analysis - to make a
*global* comment like this, we need to look at *more single cells
undergoing a full division*. For this reason, I re-analyzed a movie with
longer time intervals. This would make the resolution lower, but the
chance of catching more full divisions higher, since there is less
phototoxicity.

### 4.1 Custom analysis - open the files

In the folder “Fig5D-H” you can find the analysis of a 2 minute interval
time-lapse movie. I used
[`SuperSegger`](https://github.com/wiggins-lab/SuperSegger/wiki) to
track the cells and get the cell outlines, while I used
[`iSBatch`](http://singlemolecule.github.io/iSBatch/)\`s
[single-molecule biophysics imageJ
plugin](https://github.com/SingleMolecule/iSBatch/download/0.3.5-beta/single_molecule_biophysics.jar)
to track DnaX foci.

#### Import the .TIF image stack

To import the image stack `DnaX-GFP.TIF`, use
[`extr_OriginalStack()`](extr_Original). Note that these files are all a
bit bigger than what we worked with before, this, for instance, is a
time-lapse of 115 images.

``` r
image_custom <- extr_OriginalStack("Fig5D-H/DnaX-GFP.tif")
```

#### Import the cell tracks and outlines

Use
[`extr_SuperSeggerCells()$mesh`](extr_SuperSeggerCells-and-extr_SuperSeggerClist)
to get the cell tracks and outlines.

> `extr_SuperSeggerCells()` takes the cell masks of each individual cell
> from the `cellxxxx.mat`-files in the `xy1//cell` folder, and the cell
> properties (length, width, etc) from the corresponding `clist`. Note
> that below, I put “frames=1”. This is because this timelapse is taken
> on only one position, namely “xy1”. I set
“timelapse=TRUE”.

``` r
cells_custom <- extr_SuperSeggerCells("Fig5D-H/supseg", frames=1, mag="100x_DVMolgen", startframe=1, timelapse=TRUE)$mesh
```

    ## Loading required namespace: rgeos

Check the content of the mesh file using `summary(cells_custom)` and
`View(cells_custom)`.

### 4.2 Filter the full divisions

To quantify the movement of DnaX in the cells, I need to filter out the
cells which undergo a full division, or in other words: remove the cells
which don’t grow, only cover a part of a division, or which are
segmented wrongly. I start with the function `percDivision()` which
filters the cells by growth speed and classifies whether a cell probably
underwent a full division.

> SuperSegger is a really good program for detecting division cycles,
> tracking genealogy and more, check their [web
> page](https://github.com/wiggins-lab/SuperSegger/wiki) for more
> information\! For the sake of testing BactMAP’s capabilities, I’ll use
> the function [`percDivision()`](Time-Lapse-Analysis#percdivision) to
> filter out full divisions and classify them.

``` r
perc_custom <- perc_Division(cells_custom)
```

> `perc_Division()` returns a list of four elements of which the most
> important is a dataframe called `$timelapse`, which is the same as the
> input dataframe `cells_custom`, but gained a few variables which are
> explained [here](Time-Lapse-Analysis#perc_division). The other three
> variables `mean_by_percentage`, `plot_growth` and `plot_avgrowth` are
> summarizing the results.

Since `perc_custom$timelapse` is a copy of `cells_custom` with extra
variables, I’ll overwrite `cells_custom`:

``` r
cells_custom <- perc_custom$timelapse
```

Have a look at this dataframe using `View()` and `summary()`.

To filter out non-growing cells and cells which didn’t undergo a full
division, I need to look at the variables `fulldivision` and `growth`.
Cells where `fulldivision==0` did not undergo a full division, cells
where `growth=="none"` had a linear growth coefficient (`coeff`)
negative or close to zero. Let’s delete these cells by
subsetting:

``` r
cells_custom <- cells_custom[cells_custom$fulldivision!=0 & cells_custom$growth!="none",]
```

Now I have a dataset which is a nice starting-point for analysis.

### 4.3 Plot the average localization per division

For snap-shot data, I am used to make demographs: localization plots
based on cell length. For time-lapses, it can also be very useful to
combine the data of all cells together, but instead of cell length, I’d
rather use cell division. To be able to do this,`perc_Division()` takes
the cell division time of each cell as a `percentage of division` where
`0`== cell birth, and `100` equals cell death (or division). In this
way, it is possible to combine and plot all cells, no matter their size
or growth speed, based on their division.

To make a kymograph based on division percentage, first combine the
`cells_custom` with the `image_custom` so the pixel values are connected
to the cell information.

``` r
cells_image <- extr_OriginalCells(image_custom, cells_custom)
```

Now, I can use `bactKymo()` to plot the fluorescence over division.
[`bactKymo()`](Plots-using-TIFFs#bactkymo) has the option `percDiv`.
When put to `TRUE`, the cell fluorescence will be binned per division
percentage.

``` r
bactKymo(cells_image$rawdata_turned, timeD=TRUE, percDiv=TRUE, sizeAV=TRUE, mag="100x_DVMolgen")
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/bactkymo_perc-1.png)<!-- -->

### 4.4 Cluster Analysis

In the kymograph above, there is not a very clear moment in time where
DnaX dissociates and associates. This is rather unsurprising, since this
is an average of xx cells. I wanted to know if I could find some groups
of general behavior *within these cells* using cluster analysis methods.
I didn’t find it easy to find suitable cluster analysis methods for
time-based data. Finally, I decided to reduce the dimensions of my data
(keeping the time dimension) and use the R package
[`TSClust`](https://cran.r-project.org/web/packages/TSclust/TSclust.pdf),
which is dedicated to time-series clustering.

> Please note that from now on I will use basic R code and common
> packages without going into much detail on these functions. I will add
> links to their documentation so it should be possible to find out more
> about them. If you have any questions on specific code, don’t hesitate
> to ask me.

Even though I already discarded non-growing cells & cells with a
too-short division time, I decided to go through the kymographs and see
if the quality of the kymographs is high enough. I only selected on
growth using `perc_Division()`, but there also might be cells without
detectable fluorescence, or wrongly segmented cells, and I see no other
way to check for these than by eye, unfortunately. To do this as well,
save the PDF of seperate kymographs again:

``` r
cairo_pdf(filename="Kymos_cluster.pdf", onefile=TRUE)

bactKymo(cells_image$rawdata_turned, timeD=TRUE, sizeAV=TRUE, mag="100x_DVMolgen")

dev.off()
```

Based on this, I selected a group of cells to discard. Some cells did
not grow, some have a very low fluorescence, and some only have
fluorescence on the edge of the cell. I saved their cell numbers in
`classification_eye.csv`. For the tutorial, I suggest you do your own
selection (or if you wish, skip this step below).

#### Discard cells

I remove the cells from `cells_custom` and `cells_image`:

``` r
class_eye <- read.csv("Fig5D-H/classification_eye.csv", header=TRUE)

cells_custom <- cells_custom[!cells_custom$cell%in%class_eye$cell,]
cells_image$rawdata_turned <- cells_image$rawdata_turned[!cells_image$rawdata_turned$cell%in%class_eye$cell,]
```

#### Reduce the dimensions of the data

To detect different groups of dnaX localization, I group the cells by
*mean cell fluorescence* over time. I think this is possible because I’m
mostly interested in when *DnaX associates and dissociates*: there I
would expect a *drop in fluorescence*. Of course, it might be possible
that the median cell fluorescence or the variance in fluorescence in the
cell are better indicators.

``` r
#add percentage of division to cells_image
cells_m <- perc_Division(cells_image$rawdata_turned)$timelapse

#remove background fluorescence: background here is taken as the mean
cells_m$values <- cells_m$values - mean(cells_m$values)

#get mean fluorescence
cells_m <- unique(cells_m[,c("cell", "frame", "values", "percentage", "percentage_binned", "division")])
cells_mean <- aggregate(cells_m$values,
                        by=list("cell"=cells_m$cell,
                                "frame"=cells_m$frame,
                                "percentage"=cells_m$percentage,
                                "percentage_binned"=cells_m$percentage_binned,
                                "division" = cells_m$division),
                        FUN=mean)

#unique identifier for each cell per division cycle
cells_mean$celldiv <- paste(cells_mean$cell, cells_mean$division, sep="_")
```

#### Amplification

Now I have a small dataframe `cells_mean` with a mean fluorescence
intensity `x` for each cell per image frame. The next step is to
*equalize the division time to percentages with the same interval*. I do
this using the percentage of division, but I don’t want to loose too
much resolution by binning it to only 10 bins. Therefore I amplify my
datapoints and bin it in 100 groups afterwards. Then I pre-shape the
dataframe in long format, which is the necessary format for clustering
by TSClust.

``` r
#order cells by cell number and frame
cells_mean <- cells_mean[order(cells_mean$cell, cells_mean$frame),]

#get values per cell/division identifier in correct order
list_values <- lapply(unique(cells_mean$celldiv), function(y) cells_mean$x[cells_mean$celldiv==y])

#amplify these lists
list_values <- lapply(list_values, function(y) rep(y, each=10))
#identify each list of values
names(list_values) <- unique(cells_mean$celldiv)

##binning
list_bins <- lapply(c(1:length(list_values)),
                    function(y) data.frame( "percentage"=cut(c(1:length(list_values[[y]])), breaks=100, labels=c(1:100)),
                                            "values"=list_values[[y]],
                                            "celldiv"=names(list_values)[[y]])
                    )

#combine bins to single points (by mean())
list_bins <- lapply(list_bins, function(y) aggregate(y$values,
                                                     by=list("percentage"=y$percentage,
                                                             "celldiv"=y$celldiv),
                                                     FUN=mean)
                    )

#turn list into dataframe
dataframe_bins <- do.call('rbind', list_bins)
colnames(dataframe_bins)[3] <- "values"

#make into long format (needed by TSclust)
dataframe_bins <- tidyr::spread(dataframe_bins, key=percentage, value=values)
#rownames into celldiv (needed by TSclust)
rownames(dataframe_bins) <- dataframe_bins$celldiv
#remove celldiv column
dataframe_bins$celldiv <- NULL
```

#### Hierarchical clustering with TSclust

Now I will start the hierarchical clustering. I wrote a small function
(below) to run this automatically:

``` r
cluster_summary <- function(timedataframe, clustertype="COR"){
  #create dissimilarity matrix using TSclust.
  dif_COR <- TSclust::diss(as.matrix(timedataframe), clustertype)
  #a bit of shuffeling (from dataframe to matrix and back to be able to plot a rasterplot)
  forplot <- as.data.frame(as.matrix(dif_COR))
  forplot$x <- rownames(forplot)
  forplot <- tidyr::gather(forplot, y, value, -x)
  forplot <- forplot[order(forplot$value),]
  #a rasterplot comparing the different cell profiles
  matrixplot <- ggplot2::ggplot(forplot, ggplot2::aes(x=x,y=y,fill=value)) + ggplot2::geom_raster() + ggplot2::scale_fill_viridis_c() + ggplot2::theme_minimal()
  #and hierarchical clustering of the dissimilarity matrices
  hierclust <- hclust(dif_COR)
  return(list("dissMatrix" = dif_COR, "rasterPlot" = matrixplot, "hclust_result" = hierclust))
}
```

This function uses TSclust for creating a dissimilarity matrix. This can
be then used to create a hierarchical clustering. There are different
methods for creating the matrix, check [`TSclust's extensive
documentation`](https://cran.r-project.org/web/packages/TSclust/TSclust.pdf)
for more information. I start by using the correlation method.

``` r
valueclust <- cluster_summary(dataframe_bins, "COR")

plot(valueclust$hclust_result)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/hierclust_cor-1.png)<!-- -->

You can see that there are 2 very outstanding groups, after that a few
groups split very rapidly. Because there is quite a “high-up” first
split in the groups on the right side, I decide to start with clustering
in 3 groups. For this I made another small function:

``` r
addGroups <- function(oriData, clusterData, breaks, DN){
  C1 <- cutree(clusterData, breaks) #cut the clustered data
  C1 <- as.data.frame(C1)
  C1$celldiv <- rownames(C1)
  colnames(C1) <- c(DN, "celldiv") #in my case the name of my variables is always "celldiv" but surely needs to be changed when exporting this function to other functionalities
  oriData <- merge(oriData, C1) #add cluster group name to original data
  return(oriData)
}
```

Now I can add group names to my datasets `cells_mean` and `cells_image`:

``` r
cells_mean <- addGroups(cells_mean, valueclust$hclust_result, 3, "COR")
cells_image_grouped <- merge(cells_image$rawdata_turned, cells_mean[,c("cell", "frame", "division", "COR")])
```

### 4.5 Visualizing the clustered data

And finally, I can have a look at my cells. Does it make sense?

First, I’ll visualize the data we used for the clustering: the mean
fluorescence over time. I use, as always, `ggplot2` for this.

``` r
library(ggplot2)

ggplot(cells_mean) +
  geom_path(aes(x=percentage,
                y=x,
                group=celldiv)) +
  facet_grid(~COR)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plot_clusters-1.png)<!-- -->

As you see, it’s a bit messy, but it seems like in the first group,
fluorescence goes up, in the second it goes down, and in the last it
stays more or less the same. I’ll make the plot a bit easier to look at
(note that I use the same color as I used in the track plots above):

``` r
reddish <- "#B63679FF"

ggplot(cells_mean) +
  geom_path(aes(x=percentage,
                y=x,
                group=celldiv),
            alpha=0.4) +
  facet_grid(~COR) +
  theme_minimal() +
  geom_smooth(aes(x=percentage,
                  y=x),
              color=reddish,
              fill=reddish) +
  ylab("Mean fluorescence intensity (AU)")
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plot_clusters2-1.png)<!-- -->

Now, let’s have a look at the kymographs of the three groups by division
percentage.

``` r
#make a list of  three kymo plots based on COR
threeKymos <- lapply(c(1:3), function(y)
  bactKymo(cells_image_grouped[cells_image_grouped$COR==y,], percDiv=TRUE, sizeAV=TRUE, timeD=TRUE)
)

#use arrangeGrob to plot them all on one page
plot(gridExtra::arrangeGrob(grobs=threeKymos, nrow=1))
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plot_kymos-1.png)<!-- -->

Now, finally, let’s have a look at the single kymographs of each group.
For this, I put them all in one big PDF.

``` r
listofgroupedkymos <- lapply(c(1:3), function(y)
  gridExtra::arrangeGrob(
    grobs=bactKymo(cells_image_grouped[cells_image_grouped$COR==y,], sizeAV=TRUE, timeD=TRUE, legend=FALSE)
  )
)

cairo_pdf(filename="kymo-per-group.pdf", onefile=TRUE, width=20, height=20, pointsize=4)

lapply(listofgroupedkymos, function(x) plot(x))

dev.off()
```

When looking at the groups, it seems like in group one, the replisome
dissociates towards the end of the cell cycle and re-appears on one or
two sides of the cell. In some instances, however, there is no clear
association. In group 2, there is no or low fluorescence at the
beginning of the cell, but after that two replisomes associate and stay
until the end of the cycle. I think that in this group, association and
dissociation happens to quickly after each other to see within the 2
minute interval. In the last group, no clear dissociation, splitting, or
association takes place. These cells could be sick, but another
possibility is that the moment of “real” cell division is determined
wrongly by the segmentation program. This could be tested by imaging the
replisome together with a membrane marker.

I finally pick three group members for the plots of my figure. Group 1:
cell 294, group 2: cell 162, group 3: cell 103.

``` r
plot(gridExtra::arrangeGrob(
  grobs = bactKymo(cells_image_grouped[cells_image_grouped$cell%in%c(294, 162, 103),],
           sizeAV=TRUE,
           timeD=TRUE,
           bins=16,
           legend=FALSE),
  nrow=1)
)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plotkymo_examples-1.png)<!-- -->

-----

## Closing & references

This is the end of the tutorial on how to use BactMAP for visualizing
time-lapses, and to get started with your own custom data analysis. For
more tutorials and function information, check out the rest of our
[wiki](Home).

### References

[Montero, P., & Vilar, J. (2014). TSclust: An R Package for Time Series
Clustering. Journal of Statistical Software, 62(1), 1-43](https://www.jstatsoft.org/article/view/v062i01)

[Paintdakhi, A., Parry, B., Campos, M., Irnov, I., Elf, J., Surovtsev,
I., & Jacobs‐Wagner, C. (2016). Oufti: an integrated software package
for high‐accuracy, high‐throughput quantitative microscopy analysis.
Molecular microbiology, 99(4), 767-777.](www.oufti.org)

[Stylianidou, S., Brennan, C., Nissen, S. B., Kuwada, N. J., & Wiggins,
P. A. (2016). SuperSegger: robust image segmentation, analysis and
lineage tracking of bacterial cells. Molecular
microbiology, 102(4), 690-700.](https://github.com/wiggins-lab/SuperSegger/wiki)

[Caldas, V. E., Punter, C. M., Ghodke, H., Robinson, A., & van Oijen, A.
M. (2015). iSBatch: a batch-processing platform for data analysis and
exploration of live-cell single-molecule microscopy images and other
hierarchical datasets. Molecular
BioSystems, 11(10), 2699-2708.](http://singlemolecule.github.io/iSBatch/)
