## Welcome to the *BactMAP* wiki.
>!! 06.2020 - If you have problems with your installed R packages since the update to R4.0.0, check out the [installation page](Download-&-Install-BactMAP)

>!! 31.03.2020 One user found an error in BactMAP today now causing trouble with plotting heatmaps of spots in cells. I resolved this problem and saved this in the development version of BactMAP. The following days I will check it and implement an update. In the meantime: please download BactMAP from the development page using:
>
>```r
>    remotes::install_github("vrrenske/bactmap")
>```
>

This package is made to make it easier for microbiologists to combine and analyse segmentation & fluorescence data derived from custom softwares like Oufti, Morphometrics, MicrobeJ or Supersegger. There are standard functions for importing several popular programs, but also options for importing CSVs with a specific structure. If your favorite segmentation or spot detection program is missing, let me know by opening an issue/request on [this page](https://github.com/veeninglab/bactmap/issues).

BactMAP uses ggplot to make visual summaries of the segmentation & fluorescence data, show the cell genealogy, plot protein trajectories in the cell and many other things. This will give you a quick overview of your data to make a decision on further analysis and custom visualization. 

This Wiki contains a manual, function documentation and examples on how to use BactMAP. Navigate through the side bar to get started. 

![](https://raw.githubusercontent.com/veeninglab/BactMAP/master/vignettes/overview4.jpg)

## What's new?

### Version 0.2 (development)

> **Version 0.2 is not released yet.** It is on the branch [`update/dependencies-and-tests` of vrrenske/bactmap](https://github.com/vrrenske/bactmap/tree/update/dependencies-and-tests). Install it with `remotes::install_github("vrrenske/bactmap@update/dependencies-and-tests")`.

1. **Works with current R and packages:** BactMAP needs R 4.1 or newer and works with ggplot2 4. Many dependencies were removed (plyr, reshape2, sp, raster, rgeos, shotGroups, ...); optional packages such as ggtree are only asked for when you need them. See the [installation page](Download-&-Install-BactMAP).

2. **New data object:** the import functions for cell outlines return a `bactmap` object, which holds the cells, outlines, spots and objects as linked tables and takes less memory. Old code keeps working: `out$mesh`, `out$spots_relative` etc. still give the old data frames. Save it with `write_bactmap()` (see [Saving Data](Saving-Data)).

3. **ggplot2 layers:** the plots of `createPlotList()`, `plotOverlay()`, `bactKymo()` and `plotCellsTime()` can be made piece by piece with ggplot2 layers. See [Plotting with ggplot2 layers](Plotting-with-ggplot2-layers).

4. **Faster and tested:** turning cells and connecting spots to cells are several times faster, the importers were tested on real Oufti, MicrobeTracker, ObjectJ, Morphometrics, SuperSegger and Ilastik data, and many bugs were fixed. The full list is in the [NEWS file](https://github.com/veeninglab/BactMAP/blob/master/NEWS.md).

5. **Tutorials updated:** all code on this wiki was run with the new version on the [example datasets](Example-Datasets-in-BactMAP) and corrected where needed.

### Version 0.1.0.1


1. **Variable name update:**` Xrotum` & `Yrotum` are now named` Xrot_micron` & `Yrot_micron`. Functions using these variables have been updated and should recognize both the old and the new variable names. In case something doesn't work with old datasets, please contact us via [email](mailto::veeninglab@gmail.com) or post an issue on this page. We also added a new function `checkVersionCompatible` to check your data and solve possible compatibility problems.

2. **Installation of `ggtree`:** Now, `ggtree` is automatically installed upon installation of BactMAP. If you still encounter installation problems, check possible solutions [here](https://github.com/veeninglab/BactMAP/issues/5) and [here (Mac)](https://github.com/veeninglab/BactMAP/issues/6).

3. **Leaner functions:** Import functions & plotting functions are now set to return only the most commonly used datasets, unless asked for more, to keep more working memory free. In practice, this means that: 

*  import functions only give back the dataframe `cellList` when asked for by setting `cellList=TRUE` in the function. 

* Other functions where returning of redundant data is turned off are: `combineDataframes`, `createPlotList` and `spotsInBox`. 

* Check each individual function documentation for more information.

4. **Updated tutorials & example code**: Browse through the Side Bar for updated tutorials, installation instructions & example workflows.

------

### Cite

van Raaphorst, R., Kjos, M., & Veening, J. W. (2020). BactMAP: An R package for integrating, analyzing and visualizing bacterial microscopy data. Molecular microbiology, 113(1), 297-308.
