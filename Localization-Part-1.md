
## Before you get started

1. Start R & load BactMAP. Find installation & loading instructions for BactMAP [here](Download-&-Install-BactMAP).

> !! 31.03.2020
> One user found an error in BactMAP today now causing trouble with plotting heatmaps of spots in cells. I resolved this problem and saved this in the *development version* of BactMAP. The following days I will check it and implement an update. In the meantime: please download BactMAP from the development page using:
>
>```r
>remotes::install_github("vrrenske/bactmap@update/dependencies-and-tests")
>```

2. Get the datasets needed for the tutorial [through this link](https://veeninglab.com/f/localization.zip). Download the zip file and extract & save it on your computer. *[If you want to do this tutorial using your own data, check BactMAP’s
import functions here.](Importing-data-using-BactMAP)*
3. Set the working directory of your R session to the extracted folder "Localization". Specify the path using the command `setwd()`, for example:

``` r
setwd("C:/the/path/to/Localization")
```

------


| :arrow_left: [Localization Overview](Localization-Tutorial-Overview) | :black_small_square: :black_medium_small_square: :black_medium_square: :black_medium_small_square: :black_small_square: | [Localization part 2: Data Import](Localization-part-2) :arrow_right:|
|-|---|--|
