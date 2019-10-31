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

> Sometimes, in the long list of updates, something goes wrong with the R libraries, causing the installation of BactMAP to fail. If this happens, close your R session and open a new one. Then, run the command above again. If you keep running into trouble, you might have a corrupted R library. Check [here](https://stackoverflow.com/questions/26570912/error-in-installation-a-r-package) how to solve this, and/or [contact us](mailto::veeninglab@gmail.com) for help.

BactMAP uses other R packages to plot and arrange data. While **ggplot2**, **plyr**, **utils**, **methods**, **stats**, **rlang** and **ggtree** will automatically be installed upon installation of BactMAP, other packages will be prompted for installation when you need them. 

## Load BactMAP

To use BactMAP's functions, you need to load the package. Do this using the command `library()`:

```r
library(bactMAP)
```

---------------------------------------




