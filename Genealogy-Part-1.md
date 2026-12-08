## Before you get started

1. Start R & load BactMAP. Find installation & loading instructions for BactMAP [here](Download-&-Install-BactMAP).
2. If you want to run this tutorial using example data, you can load the
[“ssbB”-datasets](Example-datasets-in-bactmap) which are saved [here](https://veeninglab.com/f/example_datasets.zip).
To get more information on the biological meaning of the dataset, check the
[documentation](Example-Datasets-in-BactMAP).
*[If you want to do this tutorial using your own data, check BactMAP’s
import functions here.](Importing-data-using-BactMAP)*
3. Set the working directory of your R session to the folder "data" inside the extracted folder "example_datasets". Specify the path using the command `setwd()`, for example:

``` r
setwd("C:/the/path/to/example_datasets/data")
```

4. Now, load the ggtree package (used for the tree plots) and open the following files:

``` r
library(ggtree)

load("ssbB_meanfluo.rda")
load("ssbB_phylos.rda")
load("ssbB_network.rda")

myTreeDF <- ssbB_meanfluo
myTreeNetwork <- ssbB_network
myTreePhylo <- ssbB_phylos
```
------


| :arrow_left: [Plotting Genealogy: Overview](Plotting-Genealogy) |:black_small_square:  :black_medium_small_square: :black_small_square: | [Genealogy Part 2: Data Import](Genealogy-part-2) :arrow_right:|
|-|---|--|
