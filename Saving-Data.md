To save plots, use *ggsave* from the ggplot2 package:

```r
ggsave(myPlot, filename="myPlot.PDF")
```

Alternatively, to save many plots in one PDF file, use *cairo_pdf()*:

```r

cairo_pdf("myPlots.PDF", onefile=TRUE)

myPlot1
myPlot2
myPlot3

dev.off()
```

To save R dataframes, use *save*:

```r
save(myDataFrame, file="myDataFrame.Rda")
```

To save R dataframes as CSV, use *write_csv* from the package `readr`:

```r
#only run if you didn't install readr yet:
#install.packages("readr")

#and save:
readr::write_csv(myDataFrame, "myDataFrame.csv")
```

The import functions for cell outlines (`extr_Oufti()`, `extr_MicrobeJ()`, `extr_SuperSeggerCells()`, ...) return a
`bactmap` object (since version 0.2, on the [`update/dependencies-and-tests` branch](https://github.com/vrrenske/bactmap/tree/update/dependencies-and-tests)). Save it as one `.rds` file, or as a folder of Parquet files (needs the package `arrow`), and read it back with:

```r
write_bactmap(myBactmap, "myBactmap.rds")
myBactmap <- read_bactmap("myBactmap.rds")
```



