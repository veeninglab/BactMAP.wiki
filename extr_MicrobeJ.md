
*upload MicrobeJ output into R for further analysis*

## Description
Upload the output of MicrobeJ into R. Upto now the code supports fluorescent localization data & cell outlines, both saved as seperate .CSV or .TXT files in the MicrobeJ GUI by first pressing <right click> -> expand all on one of the Results columns and then pressing <right click> -> export for both the cell contour dataset and the fluorescent localization dataset.

## Warning
This function only works properly with certain features enabled in the MicrobeJ setup!

* For **cell outlines**, make sure to select `shape descriptors/contour` in your `Bacteria detection` tab in MicrobeJ. If you detect **chains** or **clumps** then also select `shape descriptors/contour` in the options within.
* Similarly, if you want to select **objects** (maxima/filaments), also select `shape descriptors/contour` there.




## Usage
```r 
extr.MicrobeJ(dataloc, spotloc, mag, sepspot=",", sepmesh=",", sepobj=",", cellList=FALSE)
```

## Arguments
* **dataloc**: path of the exported microbeJ comma-seperated file (.csv or .txt) containing the outlines of the bacterial cells.

* **spotloc**: path of the exported microbeJ comma-seperated file (.csv or .txt) containing the sub-directory with fluorescent spot coordinates

* **mag**: the pixel conversion factor to be used (see [addPixels2um](https://github.com/vrrenske/BactMAP/wiki/addPixels2um))

* **sepspot**: default is ",". when the to-be-imported .csv/txt is seperated by another value, change here.

* **sepmesh**: default is ",". when the to-be-imported .csv/txt is seperated by another value, change here.

* **sepobj**: default is ",". when the to-be-imported .csv/txt is seperated by another value, change here.

* **cellList**: when cellList==TRUE, the dataframe 'cellList' (see **Values **below) will be in the output list.

## Details
Input either dataloc, spotloc or both to receive a list of dataframes containing the microbeJ data.

Use [`getPixels2um()` and `addPixels2um()`](Pixels2um) to check which conversion factors are loaded and to add new ones.

## Value
List of items containing:

* **$mesh**:	dataframe containing MicrobeJ outlines of the cell

* **$spotframe**:	dataframe containing MicrobeJ spot x/y coordinates and cell identifying number.

* **$spots_relative**: dataframe containing the relative x/y coordinates of the spots inside the cell

* **$cellList**: (a list of) the original input dataframe(s)

* **$pixels2um**: the pixel conversion factor used in the function


## References
https://microbej.com

Ducret, A., Quardokus, E.M. and Brun, Y.V., 2016. MicrobeJ, a tool for high throughput bacterial cell detection and quantitative analysis. Nature microbiology, 1, p.16077.

## Examples

```{r ex, eval=FALSE}
##upload MicrobeJ datasets
dataloc <- file.choose()
spotloc <- file.choose()
##extract data
micdata <- extr.MicrobeJ(dataloc, spotloc, mag = "100x_FRAP")
```
-------------
Back to [Overview of Import Functions](Importing-Data-Using-Bactmap)