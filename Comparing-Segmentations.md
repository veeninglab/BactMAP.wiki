
# Goal of the Tutorial

While doing the tutorial, you will learn:

1. How to import segmentation data and TIFF images.
2. How to combine datasets from different conditions.
3. How to use `ggplot2` to plot comparisons between different conditions.
4. How to do simple statistical tests in R.

## Background

In this tutorial, I will show you how you can use BactMAP to help you
decide which segmentation program you should use for your microorganism. I ran
the analysis in this tutorial for figure S1 and S2 of our [preprint](https://www.biorxiv.org/content/10.1101/728782v1), where
I compared the segmentation outputs of different programs (and people)
for both *S. aureus* and *S. pneumoniae* images.

In the tutorial, I'll through the analysis of the *S. pneumoniae* image.
You can do the whole analysis with the *S.
aureus* image (or your own data) instead.

For the *S. pneumononiae* analysis, I asked my colleagues if they could
segment the image below. In this image, the cells are induced with
ZnCl<sub>2</sub> to induce the expression of a fluorescent protein. The
addition of ZnCl<sub>2</sub> leads to a chainy phenotype which is
particularly difficult to segment. Therefore I was curious if there was
a specific program performing better at this task than others. I was
also curious to see whether our personal preferences and beliefs (when
should 2 cells be split?) are influencing the outcome of the
segmentation.

![*S. pneumoniae* D39](phase_pneumo_comparing2.jpg)

Three of my colleagues and myself segmented the image. One of my
colleagues even did it twice using two different programs. You can find
the settings they used in the *.zip* folder you downloaded, and read more about
the dataset [here](Comparing-Segmentations-of-Streptococcus-pneumoniae). Note: this
is just a quick, exploratory experiment we did - I hope this can be the
start of a proper and more thorough benchmarking\!

-----

## Contents

1. [Before Getting Started](Segmentation-Tutorial-Part-1)
2. [Data Import](Segmentation-Tutorial-Part-2)
3. [A Closer look](Segmentation-Tutorial-Part-3)
4. [Combine all Datasets with combineDataframes](Segmentation-Tutorial-Part-4)
5. [Using ggplot2 to compare segmentations_files](Segmentation-Tutorial-Part-5)
6. [Using plotRaw to compare segmentations visually](Segmentation-Tutorial-Part-6)
7. [Statistical Tests](Segmentation-Tutorial-Part-7)
8. [Extra's](Segmentation-Tutorial-Part-8)
9. [Resources](Segmentation-Tutorial-Part-9)


------------

| :arrow_left: [Tutorials Overview](Tutorials) |  [Segmentation Tutorial part 1: Before getting Started](Segmentation-Tutorial-part-1) :arrow_right:|
|-|---|
