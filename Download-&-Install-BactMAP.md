To download BactMAP from gitHub, you need the R package **devtools** or **remotes**. I would recommend **remotes** since the package is a little more lightweight than devtools, but other than that the functions work the same. First, install the package of your choice:

```r
install.packages('remotes')
```

Then, install BactMAP:

```r
remotes::install_github('veeninglab/bactMAP')`
```
BactMAP uses a few other R packages to plot and arrange data. While **ggplot2**, **plyr**, **utils**, **methods**, **stats** and **ggtree** will automatically be installed upon installation of BactMAP, other packages will be prompted for installation when you need them. If you prefer having all packages BactMAP uses in one go, install BactMAP with the option *dependencies=TRUE*:

```r
remotes::install_github('veeninglab/bactMAP', dependencies=TRUE)`
```
Now you have installed BactMAP! To use it, load the package:

```r
library(bactMAP)
```
