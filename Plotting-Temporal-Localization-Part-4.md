
### Cell towers

To make cell towers, I use the connected pixel values and cell outlines
(`myCells_DnaX` and `myCells_FtsZ`) as input for the function
[`plotCellsTime()`](Time-Lapse-Analysis#plotcellstime). I can give my
preferred `viridis` color palette and the cell number `cellN` to the
function:

``` r
plotCellsTime(myCells_DnaX$rawdata_turned, viridisoption="viridis", cellN=4)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plotcellstime-1.png)<!-- -->

As you see, this cell tower has too many intervals to make a good
figure. Let’s subset the data again so we only take every 4th frame. For
this, I use `%%`, the operator for the
modulus.

``` r
plotCellsTime( myCells_DnaX$rawdata_turned[myCells_DnaX$rawdata_turned$frame%%4==0,],
               viridisoption="viridis",
               cellN=4)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plotcellstime2-1.png)<!-- -->

Now the only thing that is left is to do the same for the `myCells_FtsZ`
dataframe, here I give the cell tower the same color as the FtsZ
kymograph, `magma`:

``` r
plotCellsTime( myCells_FtsZ$rawdata_turned[myCells_FtsZ$rawdata_turned$frame%%4==0,],
               viridisoption="magma",
               cellN=4)
```

![](Time-Lapse-of-DnaX-and-FtsZ_files/figure-gfm/plotcellstime3-1.png)<!-- -->


-----

| :arrow_left: [Plotting Temporal Localization Part 3: Making Kymographs](Plotting-Temporal-Localization-Part-3) | :black_small_square: :black_medium_small_square: :black_small_square: | [Plotting Temporal Localization Part 5: Plotting Cell Trajectories: Preparation](Plotting-Temporal-Localization-part-5) :arrow_right:|
|-|---|--|
