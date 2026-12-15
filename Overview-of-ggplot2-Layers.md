*New in version 0.2.* **Version 0.2 is not released yet.** It is on the
branch [`update/dependencies-and-tests` of
vrrenske/bactmap](https://github.com/vrrenske/bactmap/tree/update/dependencies-and-tests).
Install it with
`remotes::install_github("vrrenske/bactmap@update/dependencies-and-tests")`.

All `geom_` and `stat_` layers of BactMAP on one page, each with a small
example. They are ggplot2 layers, so they combine with any other layer,
facet, scale or theme. See [Plotting with ggplot2
layers](Plotting-with-ggplot2-layers) for a longer walk-through, and the
help page of each layer in R (`?stat_cell_profile`) for all options.

| Layer | Plots | Data |
|----|----|----|
| [`geom_cell_outline()`](#geom_cell_outline) | cell or object outlines | outlines |
| [`stat_mean_outline()`](#stat_mean_outline) | the mean outline of a group of cells | outlines |
| [`stat_cell_projection()`](#stat_cell_projection) | spot positions on the mean cell, as a density | spots |
| [`stat_demograph()`](#stat_demograph-and-geom_cell_poles) | spot positions along the cell, cells ordered by length | spots |
| [`geom_cell_poles()`](#stat_demograph-and-geom_cell_poles) | the cell poles, for a demograph | any |
| [`stat_cell_profile()`](#stat_cell_profile) | mean fluorescence along the cell | image pixels |
| [`stat_cell_heatmap()`](#stat_cell_heatmap) | mean fluorescence over the mean cell | image pixels |
| [`stat_cell_demograph()`](#stat_cell_demograph) | fluorescence along every cell (or group of cells), ordered by length | image pixels |
| [`stat_kymograph()`](#stat_kymograph) | fluorescence along the cell over time | image pixels of one cell |
| [`geom_rotated_pixel()`](#geom_rotated_pixel) | image pixels as squares, turned with the cell | image pixels |

And to style them: `scale_fill_bactmap()` / `scale_colour_bactmap()`
(the BactMAP [color palettes](Color-Palettes)) and `theme_bactmap()` (a
plain theme; `dark = TRUE` for heatmaps).

## Data

The spot and outline examples use the [example
datasets](Example-Datasets-in-BactMAP): set the working directory to the
folder “data” in the extracted folder “example_datasets”.

``` r
library(bactMAP)
library(ggplot2)

load("DnaX_mesh.rda")
load("DnaX_tracks.rda")
load("TurnedCell4.rda")

# DnaX spots in pneumococcal cells; 1 pixel is 0.0646 micron
bm <- as_bactmap(spotsInBox(DnaX_tracks, DnaX_mesh, meshInOutput = TRUE), pixel_size = "100x_DVMolgen")
cells <- as.data.frame(bm, table = "cells")
outlines <- as.data.frame(bm, table = "outlines")
spots <- as.data.frame(bm, table = "spots")
spots <- spots[!is.na(spots$cell_id), ]

# three groups of cells by length
cells$size <- factor(dplyr::ntile(cells$length, 3), labels = c("short", "medium", "long"))
spots <- merge(spots, cells[c("cell_id", "size")])
outlines <- merge(outlines, cells[c("cell_id", "size")])
```

The fluorescence examples need an image with its cells: the pixels table
that [`bm_add_image()`](Importing-data-using-BactMAP#images) makes. They
use a small simulated image here: 64 rod-shaped cells with a fluorescent
band at mid-cell, which gets brighter in longer cells, and a spot at one
of the poles.

<details>

<summary>

Code to simulate the cells and the image
</summary>

``` r
set.seed(2)
n <- 8; size <- 70 * n
mask <- matrix(0L, size, size); gfp <- matrix(100, size, size)
xy <- expand.grid(x = seq_len(size), y = seq_len(size))
for (i in seq_len(n * n)) {
  cx <- ((i - 1) %% n + 0.5) * 70; cy <- ((i - 1) %/% n + 0.5) * 70
  L <- runif(1, 20, 44); a <- runif(1, 0, pi); r <- 8
  ux <- cos(a); uy <- sin(a)
  t <- (xy$x - cx) * ux + (xy$y - cy) * uy                  # position along the cell
  d <- sqrt(((xy$x - cx) - t * ux)^2 + ((xy$y - cy) - t * uy)^2)
  inside <- abs(t) <= L / 2 + r & sqrt(pmax(0, abs(t) - L / 2)^2 + d^2) <= r
  pole <- sample(c(-1, 1), 1) * (L / 2 + r - 3)
  band <- 500 * (L - 20) / 24 * exp(-t^2 / 25)              # brighter in longer cells
  spot <- 600 * exp(-((t - pole)^2 + d^2) / 10)
  idx <- cbind(xy$y, xy$x)[inside, ]
  mask[idx] <- i
  gfp[idx] <- 400 + band[inside] + spot[inside]
}
gfp <- gfp + rnorm(length(gfp), sd = 40)
```

</details>

``` r
cbm <- extr_Mask(mask, mag = 0.065)
cbm <- bm_add_image(cbm, gfp, channel = "GFP", background = "outside")
px <- as.data.frame(cbm, table = "pixels")
ccells <- as.data.frame(cbm, table = "cells")
ccells$size <- factor(dplyr::ntile(ccells$length, 3), labels = c("short", "medium", "long"))
px <- merge(px, ccells[c("cell_id", "size")])
coutlines <- merge(as.data.frame(cbm, table = "outlines"), ccells[c("cell_id", "size")])
```

## geom_cell_outline

Cell outlines in the image (in pixels). Map `group` to the cell.

``` r
ggplot(outlines[outlines$frame == 1, ], aes(x, y, group = cell_id)) +
  geom_cell_outline() +
  geom_point(data = spots[spots$frame == 1, ], aes(x, y), inherit.aes = FALSE, colour = "red", size = 0.8) +
  coord_fixed() + theme_bactmap()
```

![](Overview-of-ggplot2-Layers_files/geom_cell_outline-1.png)<!-- -->

## stat_mean_outline

The mean outline of a group of cells, from the outlines laid flat
(`x_rel`, `y_rel`).

``` r
ggplot(outlines, aes(x_rel, y_rel, length = length)) +
  geom_path(aes(group = cell_id), alpha = 0.05) +
  stat_mean_outline(aes(colour = size)) +
  coord_fixed() + theme_bactmap()
```

![](Overview-of-ggplot2-Layers_files/stat_mean_outline-1.png)<!-- -->

## stat_cell_projection

Spot positions scaled to the mean cell, as a density; with
`stat_mean_outline()` on top.

``` r
ggplot(spots, aes(x_rel, y_rel, length = length, width = width)) +
  stat_cell_projection() +
  stat_mean_outline(data = outlines, colour = "white") +
  scale_fill_bactmap("GreenYellow") +
  facet_wrap(~size, ncol = 1) +
  coord_fixed() + theme_bactmap(dark = TRUE) + labs(x = "micron", y = "micron")
```

![](Overview-of-ggplot2-Layers_files/stat_cell_projection-1.png)<!-- -->

## stat_demograph and geom_cell_poles

Spot positions along the cell, with the cells ordered by length;
`geom_cell_poles()` adds the poles.

``` r
ggplot(spots, aes(y = x_rel, length = length, cell = cell_id)) +
  stat_demograph(alpha = 0.5, size = 0.6) +
  geom_cell_poles(colour = "grey30") +
  labs(x = "cell, ordered by length", y = "position along the cell (micron)") + theme_bactmap()
```

![](Overview-of-ggplot2-Layers_files/stat_demograph-1.png)<!-- -->

## stat_cell_profile

The mean fluorescence along the cell, on the mean cell length. Each cell
counts once (map `cell`); a ribbon gives the standard error. With
`orient = TRUE`, each cell is turned so its brighter half is on the
right, so a pattern at one pole is not averaged out (here the polar
spot). `fold = TRUE` averages both halves.

``` r
p1 <- ggplot(px, aes(x_rel, value, length = length, cell = cell_id, colour = size, fill = size)) +
  stat_cell_profile(geom = "ribbon", alpha = 0.2, colour = NA) +
  stat_cell_profile() +
  labs(x = "position along the cell (micron)", y = "GFP", title = "as the cells lie") + theme_bactmap()
p2 <- ggplot(px, aes(x_rel, value, length = length, cell = cell_id, colour = size, fill = size)) +
  stat_cell_profile(geom = "ribbon", alpha = 0.2, colour = NA, orient = TRUE) +
  stat_cell_profile(orient = TRUE) +
  labs(x = "position along the cell (micron)", y = "GFP", title = "orient = TRUE") + theme_bactmap()
patchwork::wrap_plots(p1, p2, guides = "collect")
```

![](Overview-of-ggplot2-Layers_files/stat_cell_profile-1.png)<!-- -->

## stat_cell_heatmap

The mean fluorescence over the mean cell in 2D. `orient = TRUE` as for
the profile; `mirror = TRUE` averages the four quarters of the cell.

``` r
ggplot(px, aes(x_rel, y_rel, z = value, length = length, width = width, cell = cell_id)) +
  stat_cell_heatmap(orient = TRUE) +
  stat_mean_outline(data = coutlines, aes(x_rel, y_rel, length = length), inherit.aes = FALSE, colour = "white") +
  scale_fill_bactmap("GreenYellow", name = "GFP") +
  facet_wrap(~size, ncol = 1) +
  coord_fixed() + theme_bactmap(dark = TRUE) + labs(x = "micron", y = "micron")
```

![](Overview-of-ggplot2-Layers_files/stat_cell_heatmap-1.png)<!-- -->

## stat_cell_demograph

The fluorescence along every cell, the cells ordered by length. With
many cells, `length_groups` shows the mean of groups of cells by length
instead; `orient = TRUE` turns the brighter half of each cell up. Use
`geom_cell_poles()` with the same `length_groups`.

``` r
d1 <- ggplot(px, aes(y = x_rel, fill = value, length = length, cell = cell_id)) +
  stat_cell_demograph() +
  geom_cell_poles(colour = "white") +
  scale_fill_bactmap("GreenYellow", name = "GFP") + theme_bactmap(dark = TRUE) +
  labs(x = "cell, ordered by length", y = "position along the cell (micron)", title = "every cell")
d2 <- ggplot(px, aes(y = x_rel, fill = value, length = length, cell = cell_id)) +
  stat_cell_demograph(length_groups = 16, orient = TRUE) +
  geom_cell_poles(length_groups = 16, colour = "white") +
  scale_fill_bactmap("GreenYellow", name = "GFP") + theme_bactmap(dark = TRUE) +
  labs(x = "length group", y = NULL, title = "length_groups = 16, orient = TRUE")
patchwork::wrap_plots(d1, d2, guides = "collect")
```

![](Overview-of-ggplot2-Layers_files/stat_cell_demograph-1.png)<!-- -->

## stat_kymograph

The fluorescence along one cell over time: binned along the cell and
averaged per frame. `TurnedCell4` holds the image pixels of one cell
over time (from [`extr_OriginalCells()`](extr_Original)).

``` r
kpx <- unique(TurnedCell4[c("frame", "pointN", "X_rot", "values", "max.length")])
ggplot(kpx, aes(X_rot, frame, fill = values, length = max.length)) +
  stat_kymograph(bins = 25) +
  scale_fill_bactmap("OrangeHot") +
  scale_y_reverse() +
  labs(x = "position along the cell (fraction of the length)", y = "frame") + theme_bactmap()
```

![](Overview-of-ggplot2-Layers_files/stat_kymograph-1.png)<!-- -->

## geom_rotated_pixel

Image pixels as squares turned by `angle`, to show the image of a cell
that was laid flat.

``` r
first <- TurnedCell4[!duplicated(TurnedCell4[c("frame", "pointN")]), ]
rest <- TurnedCell4[duplicated(TurnedCell4[c("frame", "pointN")]), ]
second <- rest[!duplicated(rest[c("frame", "pointN")]), ]
first$angle <- atan2(second$yt - first$yt, second$xt - first$xt)
ggplot(first[first$frame <= 6, ], aes(X_rot, Y_rot, fill = values, angle = angle)) +
  geom_rotated_pixel() +
  scale_fill_viridis_c(option = "inferno") +
  facet_wrap(~frame, nrow = 1) +
  coord_fixed() + theme_bactmap() + theme(axis.text = element_blank())
```

![](Overview-of-ggplot2-Layers_files/geom_rotated_pixel-1.png)<!-- -->
