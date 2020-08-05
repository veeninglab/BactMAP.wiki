
## Data Import

### Loading the original *.TIFF* image

First, let’s put the original *.TIFF* image into our environment using
[`extr_OriginalStack()`](extr_Original). I’ll call the imported *.TIFF*
“pneumoTIFF”.

> All BactMAP functions which convert data from other programs to a
> standard dataframe (or list of dataframes) start with
> [`extr_`](Importing-data-using-BactMAP). If you want to know more
> about a specific function, you can check it out in the BactMAP
> documentation. For instance, when you want to know more
> [`extr_OriginalStack()`](extr_Original), type `?extr_OriginalStack` in
> your terminal for more information. You can also find it on the
> [wiki](extr_Original).

``` r
pneumoTIFF <- extr_OriginalStack('FigS2/PHASE.tif')
```

To see if the *TIFF* made it into R the right way, we can use BactMAP’s
[`plotRaw()`](Plots-using-TIFFs#plotraw) to display the *TIFF* file.

``` r
plotRaw(tiffdata=pneumoTIFF)
```

![](comparing-segmentations_files/figure-gfm/tiff1-1.png)<!-- -->

That looks good. I’ll get back to the
[`plotRaw`](Plots-using-TIFFs#plotraw) function
[later in this tutorial](Segmentation-Tutorial-Part-3).

### Import all segmentation datasets

We can use the specific [`extr_functions`](Importing-data-using-BactMAP)
to get the segmentation data into R. I’ll go through each of the progams
used by our lab members below.

> If you use the *S. aureus* dataset instead in this tutorial, check the
> sources of each dataset in the
> [documentation](Comparing-Segmentations-of-Staphylococcus-aureus) so you know which function
> to use for which subset. If you are using your own datasets, make sure
> to go through the [`extr_functions`](Importing-data-using-BactMAP) to
> see how you can import your data.

#### SuperSegger

Jun used SuperSegger and Oufti to segment the image. Let’s first import
his SuperSegger results using the function
[`extr_SuperSeggerCells()`](extr_SuperSeggerCells-and-extr_SuperSeggerClist).

> `extr_SuperSeggerCells()` requires the following variables:
>
>   - the path where the SuperSegger data is saved
>   - the amount of frames you analyzed (in our case, just 1)
>   - (optional) the magnification converter you want to use. I saved
>     our magnification converters into BactMAP. Use the function
>     `getPixels2um()` to see which ones I saved, and type
>     [\`?Pixels2um](pixels2um) in your console for more information on how to add a new
>     conversion factor.
>   - the start number of your frames. BactMAP finds the cell information in the SuperSegger subfolder(s)
>     starting with "xy". In our case, we have only one subfolder which is called "xy1", so I put "startframe" to 1.

``` r
junSeg <- extr_SuperSeggerCells("FigS2/SgmentationTest.Jun/SuperSegger", 1, mag="100x_FRAP", startframe=1)
```

#### Oufti

Jun also used [`Oufti`](https://www.oufti.org) to segment the image, just as
Clement did. We can get both of their analyses into the R environment
using the function [`extr_Oufti`](extr_Oufti).

> `extr_Oufti` needs the following variables:
>
>   - The MATLAB or CSV file output from Oufti
>   - (Optional) the magnification
converter.

``` r
junOuf <- extr_Oufti("FigS2/SgmentationTest.Jun/Oufti/PHASE.tif.mat", mag = "100x_FRAP")

clemOuf <- extr_Oufti("FigS2/Seg_Clement/PHASE_Clement.mat", mag="100x_FRAP")
```

#### MicrobeJ

Lance used [`MicrobeJ`](https://microbej.com) for segmentation and saved the
contours of the cells as a *.csv*-file. Check the [`extr_MicrobeJ()`](extr_MicrobeJ) documentation for instructions on how to obain the contour csv from MicrobeJ.
Make sure you have an updated
version of MicrobeJ (>5.13) if you want to do this yourself. We use
[`extr_MicrobeJ()`](extr_MicrobeJ) to get Lance’s data into R.

> `extr_MicrobeJ` requires:
>
>   - dataloc: the *countour* .CSV dataset output from MicrobeJ
>   - the magnification converter (Obligatory\! If you forget, the
>     function will ask you)
>   - (optional) spotloc: the output of detected Maxima from
MicrobeJ

``` r
lanceMic <- extr_MicrobeJ(dataloc="FigS2/Segmentation.Lance/Contour.csv", mag="100x_FRAP")
```

#### 3.2.4 Morphometrics

Finally, I used
[`Morphometrics`](https://simtk.org/projects/morphometrics) to get the
cell outlines. The function for importing Morphometrics output is
[`extr_Morphometrics()`](extr_Morphometrics).

> `extr_Morphometrics` requires:
>
>   - The MATLAB *CONTOURS* output from Morphometrics
>   - (optional) the magnification
converter

``` r
renMorph <- extr_Morphometrics("FigS2/Morphometrics_Renske/PHASE_17-Jan-2019_CONTOURS.mat", mag="100x_FRAP")
```


------------

| :arrow_left: [Segmentation Tutorial part 1: Before Getting Started](Segmentation-Tutorial-part-1) |  [Segmentation Tutorial part 3: A Closer Look](Segmentation-Tutorial-part-3) :arrow_right:|
|-|---|
