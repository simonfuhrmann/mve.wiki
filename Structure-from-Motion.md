> [Wiki Home](Home) ▸ **Structure from Motion**

## The MVE SfM System ##

MVE has a built-in, fully featured incremental Structure from Motion system. After creating an initial scene with images and EXIF tags using the `makescene` application, SfM reconstruction can be performed with the `sfmrecon` application.

### Relevant Literature ###

* Multiple View Geometry in Computer Vision, 2nd Edition (Hartley & Zisserman, Book, 2003)
* SIFT: Distinctive Image Features from Scale-Invariant Keypoints (Lowe, IJCV 2004)
* SURF: Speeded Up Robust Features (Bay et al., CVIU 2008)
* Robust Rotation and Translation Estimation in Multiview Reconstruction (Martinec et al., CVPR 2007)
* Bundle Adjustment in the Large (Agarwal et al., ECCV 2010)
* Photo tourism: Exploring photo collections in 3D (Snavely et al., SIGGRAPH 2006)
* Modeling the World from Internet Photo Collections (Snavely et al., IJCV 2007)
* Skeletal graphs for efficient structure from motion (Snavely et al., CVPR 2008)
* Building Rome in a Day (Agarwal et al., ICCV 2009)

## External SfM Systems ##

MVE supports import of SfM results from external SfM systems: [VisualSFM](http://homes.cs.washington.edu/~ccwu/vsfm/), [Noah Bundler](http://phototour.cs.washington.edu/bundler/) and [OpenMVG](http://imagine.enpc.fr/~moulonp/openMVG/). The import is handled using the `makescene` application.
