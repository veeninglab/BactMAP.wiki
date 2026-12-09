*New in version 0.2: the plots of `createPlotList()`, `plotOverlay()`, `bactKymo()` and `plotCellsTime()` as ggplot2 layers.* **Version 0.2 is not released yet.** It is on the branch [`update/dependencies-and-tests` of vrrenske/bactmap](https://github.com/vrrenske/bactmap/tree/update/dependencies-and-tests). Install it with `remotes::install_github("vrrenske/bactmap@update/dependencies-and-tests")`.

The plot functions of BactMAP make a whole set of plots in one go. That is quick, but if you want to change one
of them (other groups, facets, colours, an extra layer) you have to take the plot apart. The ggplot2 layers below
make the same plots, piece by piece, so you can combine them like any other ggplot2 layer:

| Layer | Plots | Replaces |
|---|---|---|
| `geom_cell_outline()` | cell outlines | |
| `stat_mean_outline()` | the mean outline of a group of cells | the mean outline of `createPlotList()` and `plotOverlay()` |
| `stat_cell_projection()` | spot or object positions scaled to one mean cell, as a 2D density | the heatmaps of `createPlotList()` and `plotOverlay(type = "projection")` |
| `stat_demograph()`, `geom_cell_poles()` | positions along the cell against the rank of the cell by length | the length and width plots of `createPlotList()` |
| `stat_kymograph()` | fluorescence binned along the cell, per frame or per cell | `prepForKymo()` + `bactKymo()` |
| `geom_rotated_pixel()` | image pixels as squares, turned with the cell | `plotCellsTime()` |
| `scale_fill_bactmap()`, `scale_colour_bactmap()` | the bactMAP [color palettes](Color-Palettes) | |
| `theme_bactmap()` | a plain theme, with `dark = TRUE` a black panel for heatmaps | |

The old plot functions still work.

## Data

The layers work on the tables of a `bactmap` object: the output of the import functions for cell outlines
(`extr_Oufti()`, `extr_MicrobeJ()`, `extr_SuperSeggerCells()`, ...), or of `as_bactmap()`. Each table has the
values of its cell (`length`, `width`, `area`, ...) on every row, and the positions inside the cell as `x_rel`
and `y_rel`. `x` and `y` are the positions in the image, in pixels; `x_rel`, `y_rel`, `length`, `width` and `area` are
in micron when the pixel size is known.

This page uses the [example datasets](Example-Datasets-in-BactMAP). Set the working directory to the folder
"data" in the extracted folder "example_datasets" and load the data:

``` r
library(bactMAP)
library(ggplot2)

load("DnaX_mesh.rda")
load("DnaX_tracks.rda")
load("TurnedCell4.rda")

#connect the DnaX spots to the cells and make a bactmap object; 1 pixel is 0.0646 micron (mag "100x_DVMolgen")
bm <- as_bactmap(spotsInBox(DnaX_tracks, DnaX_mesh, meshInOutput = TRUE), pixel_size = "100x_DVMolgen")
bm

#the tables as data frames
cells <- as.data.frame(bm, table = "cells")
outlines <- as.data.frame(bm, table = "outlines")
spots <- as.data.frame(bm, table = "spots")
spots <- spots[!is.na(spots$cell_id), ] #only the spots inside a cell
```

## Cell outlines

Map `group` to `cell_id`, so each cell gets its own outline:

``` r
ggplot(outlines[outlines$frame == 1, ], aes(x, y, group = cell_id)) +
  geom_cell_outline() +
  geom_point(data = spots[spots$frame == 1, ], aes(x, y), inherit.aes = FALSE, colour = "red", size = 1) +
  coord_fixed() +
  theme_bactmap() +
  labs(x = "x (pixel)", y = "y (pixel)")
```

![](Plotting-with-ggplot2-layers_files/outlines.png)

## Projection of spots on the mean cell

`stat_cell_projection()` scales the spot positions of every cell to the mean cell size of the panel, and shows
their density. `stat_mean_outline()` draws the mean cell. To compare cells of different sizes, add a group to
the cells and facet by it:

``` r
#three groups of cells by length
cells$size <- factor(dplyr::ntile(cells$length, 3), labels = c("short", "medium", "long"))
spots <- merge(spots, cells[c("cell_id", "size")])
outlines <- merge(outlines, cells[c("cell_id", "size")])

ggplot(spots, aes(x_rel, y_rel, length = length, width = width)) +
  stat_cell_projection() +
  stat_mean_outline(data = outlines, colour = "white") +
  scale_fill_bactmap("GreenYellow") +
  facet_wrap(~size, ncol = 1) +
  coord_fixed() +
  theme_bactmap(dark = TRUE) +
  labs(x = "length axis (micron)", y = "width axis (micron)")
```

![](Plotting-with-ggplot2-layers_files/projection.png)

## Demograph

`stat_demograph()` puts each cell at its rank by length on the x axis (per panel, so facets work), and
`geom_cell_poles()` draws the poles of the cells at the same ranks:

``` r
ggplot(spots, aes(y = x_rel, length = length, cell = cell_id)) +
  stat_demograph(alpha = 0.5, size = 0.8) +
  geom_cell_poles(colour = "grey30") +
  theme_bactmap() +
  labs(x = "cell, ordered by length", y = "position along the length axis (micron)")
```

![](Plotting-with-ggplot2-layers_files/demograph.png)

Map `y` to `y_rel` (and `length` to `width`) for the positions along the width, or set `relative = TRUE` to divide the
positions by the cell length.

## Kymograph

`stat_kymograph()` bins the fluorescence along the cell and averages it per row: per frame, as below, or per cell.
`TurnedCell4` holds the image pixels of one cell over time (the output of
[`extr_OriginalCells()`](Plots-using-TIFFs)):

``` r
pixels <- unique(TurnedCell4[c("frame", "pointN", "X_rot", "values", "max.length")])

ggplot(pixels, aes(X_rot, frame, fill = values, length = max.length)) +
  stat_kymograph(bins = 25) +
  scale_fill_bactmap("OrangeHot") +
  scale_y_reverse() +
  theme_bactmap() +
  labs(x = "position along the cell (fraction of the cell length)", y = "frame")
```

![](Plotting-with-ggplot2-layers_files/kymograph.png)

## Image pixels of a turned cell

`geom_rotated_pixel()` draws each pixel as a square turned by `angle`, so you can show the image of a cell that was
laid flat. In `TurnedCell4` each pixel has four rows (its corners); the angle follows from the first two corners:

``` r
first <- TurnedCell4[!duplicated(TurnedCell4[c("frame", "pointN")]), ]
rest <- TurnedCell4[duplicated(TurnedCell4[c("frame", "pointN")]), ]
second <- rest[!duplicated(rest[c("frame", "pointN")]), ]
first$angle <- atan2(second$yt - first$yt, second$xt - first$xt)

ggplot(first[first$frame <= 6, ], aes(X_rot, Y_rot, fill = values, angle = angle)) +
  geom_rotated_pixel() +
  scale_fill_viridis_c(option = "inferno") +
  facet_wrap(~frame, nrow = 1) +
  coord_fixed() +
  theme_bactmap() +
  theme(axis.text = element_blank())
```

![](Plotting-with-ggplot2-layers_files/rotated_pixels.png)

## Old data frames

The layers also work on the old data frames (`mesh`, `spots_relative`, `object_relative`), as long as you map the
columns. For instance the mean outline of the cells of the Van-FL example, per condition:

``` r
load("VanFL_meshWT.rda")
load("VanFL_meshDM.rda")
meshes <- combineDataframes(list(VanFL_meshWT, VanFL_meshDM), listofconditions = list("WildType", "DeltaMapZ"))$finalframe
meshes$cellkey <- paste(meshes$condition, meshes$frame, meshes$cell)

ggplot(meshes, aes(Xrot_micron, Yrot_micron)) +
  geom_path(aes(group = cellkey), alpha = 0.05, linewidth = 0.2) +
  stat_mean_outline(aes(length = max_um), colour = "red") +
  facet_wrap(~condition) +
  coord_fixed() +
  theme_bactmap()
```

![](Plotting-with-ggplot2-layers_files/old_data_frames.png)

------

See also the help pages of each layer in R, for instance `?stat_cell_projection`.
