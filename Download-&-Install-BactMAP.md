## Get started with R

BactMAP is an R package: a set of command-line functions which can be used in R. You can run R from command-line, but I recommend to download Rstudio Desktop as well, which makes it easier to see your data and generally keep track of what you are doing. A good, comprehensive explanation + instructions how to download and install R and Rstudio can be found [here](https://moderndive.netlify.com/1-getting-started.html). 

Prior knowledge of R is not necessary to use BactMAP, but it certainly helps speed up the learning curve. Find a good list of resources for getting to know R [here](https://education.rstudio.com/learn/beginner/).

## Install BactMAP

R packages can be downloaded and installed from command line in Rstudio. When packages are approved by [CRAN](https://cran.r-project.org/), the **C**omprehensive **R** **A**rchive **N**etwork, you can do this using `install.packages()`. Because BactMAP is still in development, it is not submitted to CRAN yet. To download BactMAP from gitHub, you need the R package `remotes` to obtain the function `install_github()`. 

In your Rstudio console, first type the following to install `remotes`: 

```r
install.packages('remotes')
```

Then, install BactMAP:

```r
remotes::install_github('veeninglab/bactMAP')
```

`remotes` will install BactMAP from github, but it will also check your installed packages for updates. Choose whether you want to update your packages when it asks for it. 

> If you run into errors when installing packages, you might have conflicting files in your R package library. Check [this post](https://github.com/veeninglab/bactmap/issues/5) for possible solutions and/or to leave comments/suggestions. When you are using a Mac and you get an error mentioning `xcrun`, check [this post](https://github.com/veeninglab/bactmap/issues/6) for instructions on solving this problem.

BactMAP uses other R packages to plot and arrange data. While **ggplot2**, **plyr**, **utils**, **methods**, **stats**, **rlang** and **ggtree** will automatically be installed upon installation of BactMAP, other packages will be prompted for installation when you need them. 

## Load BactMAP

To use BactMAP's functions, you need to load the package. Do this using the command `library()`:

```r
library(bactMAP)
```

---------------------------------------




