All the ways to get data into BactMAP, on one page. Every import function returns the cells (outlines, length,
width, area) and, when the program gives them, spots, objects and genealogy, in the same format. So the plots and
analyses work the same for all of them.

*Functions marked **0.2** are new in version 0.2.* **Version 0.2 is not released yet.** It is on the branch [`update/dependencies-and-tests` of vrrenske/bactmap](https://github.com/vrrenske/bactmap/tree/update/dependencies-and-tests). Install it with `remotes::install_github("vrrenske/bactmap@update/dependencies-and-tests")`. In version 0.2 the import functions return a `bactmap` object; see [Plotting with ggplot2 layers](Plotting-with-ggplot2-layers) for how to use it.

## Cells from segmentation programs

program | detects | function | example
--- | --- | --- | ---
[Oufti](http://www.oufti.org) | <ul><li>cell meshes</li><li>spots</li><li>objects</li><li>genealogy</li></ul> | [`extr_Oufti()`](extr_Oufti) | `extr_Oufti("cells.mat", mag = "100x_DVMolgen")`
[SuperSegger](https://github.com/wiggins-lab/SuperSegger/wiki) | <ul><li>cell meshes</li><li>spots</li><li>genealogy</li></ul> | [`extr_SuperSeggerCells()`, `extr_SuperSeggerClist()`](extr_SuperSeggerCells-and-extr_SuperSeggerClist) | `extr_SuperSeggerClist("clist.mat")`
[MicrobeJ](https://www.microbej.com) | <ul><li>cell meshes</li><li>spots</li><li>objects</li></ul> | [`extr_MicrobeJ()`](extr_MicrobeJ) | `extr_MicrobeJ("contours.csv", spotloc = "maxima.csv", mag = "100x_DVMolgen")`
[Morphometrics](https://simtk.org/projects/morphometrics) | <ul><li>cell meshes</li><li>objects</li></ul> | [`extr_Morphometrics()`](extr_Morphometrics) | `extr_Morphometrics("cells_CONTOURS.mat", mag = "100x_DVMolgen")`
[ObjectJ](https://sils.fnwi.uva.nl/bcb/objectj/) | <ul><li>cell bounding box</li></ul> | [`extr_ObjectJ()`](extr_ObjectJ) | `extr_ObjectJ("results.csv", mag = "100x_DVMolgen")`
[Ilastik](https://www.ilastik.org) (object classification) | <ul><li>cell outlines</li><li>object classes</li></ul> | `getFilesIlastik()` | `getFilesIlastik("ilastik_export", mag = "100x_DVMolgen")`
**0.2** [Omnipose](https://omnipose.readthedocs.io), [Cellpose](https://www.cellpose.org), MiSiC, DeepBacs, or any other program that makes masks | <ul><li>cell outlines, length along a curved midline, width</li><li>objects (a second mask)</li><li>spots (a table)</li></ul> | `extr_Mask()` | `extr_Mask("phase_cp_masks.tif", mag = 0.065)`
**0.2** Omnipose / Cellpose outline files (`_cp_outlines.txt`), [ImageJ](https://imagej.net) / Fiji ROIs (`.roi`, `RoiSet.zip`) | <ul><li>cell outlines, length along a curved midline, width</li><li>objects</li><li>spots (a table)</li></ul> | `extr_Outlines()` | `extr_Outlines("RoiSet.zip", image_size = "phase.tif", mag = 0.065)`
Any other program: a table of outline coordinates | <ul><li>cell meshes</li></ul> | [`extr_Meshes()`](extr_Meshes) | `extr_Meshes("outlines.csv", mag = "100x_DVMolgen")`

**Masks** (`extr_Mask()`) are images in which the pixels of each cell have the number of the cell (label masks, such
as `_cp_masks.tif`), or are all 1 or 255 (binary masks; touching cells are then not split). A stack is read as a
time series. **Outlines** (`extr_Outlines()`) that run through the border pixels of the cells, as in the Cellpose
and Omnipose text files, give exactly the same cells as the mask. Both measure the length along the midline of the
cell, so curved cells get their real length.

`mag` is the pixel size: the name of a converter (see [Pixel-Micron Conversion](Pixels2um)) or, in version 0.2, the
pixel size in micron as a number (`mag = 0.065`).

## Spots

program | function | example
--- | --- | ---
[ISBatch](http://singlemolecule.github.io/iSBatch/) peak fitter and tracker | [`extr_ISBatch()`](extr_ISBatch) | `extr_ISBatch("peaks.csv")`
Any other program: a table of spot coordinates | [`extr_Spots()`](extr_Spots) | `extr_Spots("spots.csv")`
**0.2** A table of spot coordinates, with masks or outlines | `spots =` in `extr_Mask()` and `extr_Outlines()` | `extr_Mask("masks.tif", spots = "spots.csv")`

Spots and objects from one program can be linked to the cells of another with `spotsInBox()` and `objectInBox()`:
see [Add Localization to Segmentation](Connecting-Spots-and-Objects-to-Cells).

## Images

data | function | example
--- | --- | ---
A TIFF image or stack (greyscale), for plots of the raw image | [`extr_OriginalStack()`](extr_Original) | `extr_OriginalStack("gfp.tif")`
The image pixels of each cell, laid flat (for kymographs and single-cell movies) | [`extr_OriginalCells()`](extr_Original) | `extr_OriginalCells(extr_OriginalStack("gfp.tif"), mesh)`
**0.2** The pixels of an image (e.g. fluorescence) in each cell of a `bactmap`, with their position in the cell and statistics per cell (mean, median, total, ...) | `bm_add_image()` | `bm_add_image(bm, "gfp.tif", channel = "GFP", background = "outside")`

**0.2** Images of different channels are often shifted by a pixel or so, when a filter or the camera moves between
the channels. Check it before adding an image:

function | does | example
--- | --- | ---
`bm_check_image()` | shows a few regions of the image with the cell outlines on top, for one or more shifts | `bm_check_image(bm, "gfp.tif")`
`bm_find_shift()` | estimates the shift of the image relative to the cells | `s <- bm_find_shift(bm, "gfp.tif")`
`bm_add_image(shift = )` | corrects it | `bm_add_image(bm, "gfp.tif", channel = "GFP", shift = s)`

The pixels are in the table `bm_pixels(bm)`, for the layers `stat_cell_profile()`, `stat_cell_heatmap()` and
`stat_cell_demograph()`: see the [Overview of ggplot2 layers](Overview-of-ggplot2-Layers).

## Sets of images (0.2)

Microscopy images are often saved as one set of files per position, for instance

```
exp1 - pos_001 - C=0.tif            (fluorescence)
exp1 - pos_001 - C=1.tif            (phase contrast)
exp1 - pos_001 - C=1_cp_masks.tif   (Omnipose masks)
exp1 - pos_002 - C=0.tif
...
```

`extr_Mask()`, `extr_Outlines()`, `bm_add_image()`, `bm_check_image()` and `bm_find_shift()` read all images of a
set from one folder: give the folder, `pattern` (the part of the name all images share) and `ending` (which file of
each image). The cells get the name of their image (`"001"`, `"002"`, ...) in the column `image`, and images added
later are matched to the cells by that name. `bm_files()` shows which files are found.

``` r
bm_files("folder", pattern = "exp1 - pos", ending = "cp_masks")
bm <- extr_Mask("folder", pattern = "exp1 - pos", ending = "cp_masks", mag = 0.065)
s  <- bm_find_shift(bm, "folder", pattern = "exp1 - pos", ending = "C=0", frame = "all")  # the shift per image
bm <- bm_add_image(bm, "folder", pattern = "exp1 - pos", ending = "C=0", channel = "GFP", shift = s)
```

## Your own tables, and saved data

data | function | example
--- | --- | ---
Cell outlines as a table | [`extr_Meshes()`](extr_Meshes) | `extr_Meshes("outlines.csv", mag = "100x_DVMolgen")`
Spots as a table | [`extr_Spots()`](extr_Spots) | `extr_Spots("spots.csv")`
**0.2** The output of BactMAP 0.1 (the list, or the `mesh` data frame) | `as_bactmap()` | `as_bactmap(old_output, pixel_size = "100x_DVMolgen")`
**0.2** A saved `bactmap` (`.rds`, or a folder of Parquet files) | `read_bactmap()` | `read_bactmap("experiment1.rds")`

To combine experiments, conditions or channels, see [Combine Conditions & Channels](Combining-dataframes) and, in
version 0.2, `bm_bind(bm1, bm2, condition = c("WT", "mutant"))`. To save data, see [Saving Data](Saving-Data) and,
in version 0.2, `write_bactmap(bm, "experiment1.rds")`.
