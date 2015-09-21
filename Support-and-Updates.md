> [Wiki Home](Home) ▸ [[MVE Developers Guide]] ▸ **Support and Updates**

## 2015-09-22 -- Refactored `mve::VertexInfoList` into `mve::MeshInfo` ##

* The class `mve::VertexInfoList` has been renamed to `mve::MeshInfo`. 
* The vertex classes are now available as, e.g., `mve::MeshInfo::VERTEX_CLASS_SIMPLE`. 
* The per-vertex information `mve::MeshVertexInfo` is now available as `mve::MeshInfo::VertexInfo`.

## 2015-08-19 -- Changed the `prebundle.sfm` format ##

The `prebundle.sfm` format stores viewport and pairwise matching information. The format has changed, because feature coordinates are now stored normalized. The old format can be upgraded using the `sceneupgrade` app.

## 2015-07-23 -- C++11: Replaced `util::RefPtr` with `std::shared_ptr` ##

The MVE implementation of `util::RefPtr` has been replaced with the C++11 implementation `std::shared_ptr`. The C++ pointer does not allow implicit casts between pointers in the inheritance hierarchy , and an explicit dynamic cast is necessary. Consider the following example:

    BaseImage::Ptr img = get_image();

    // Implicit casts between ImageBase::Ptr and FloatImage::Ptr will not work anymore.
    FloatImage::Ptr fimg = img;

    // Explicitly dynamic casts are necessary.
    FloatImage::Ptr fimg = std::dynamic_pointer_cast<FloatImage>(img);
    FloatImage::ConstPtr fimg = std::dynamic_pointer_cast<FloatImage const>(img);

Bottom line: Code that converts between image types down the hierarchy must use explicit casts!

## 2015-07-19 -- New `mve::View` API ##

The `mve::View` class has been completely redesigned. Each view is now represented using one directory in the file system instead of just a single file. The old format can be upgraded using the `sceneupgrade` tool. The API itself was not significantly changed:

* `MVEFileProxy` is gone. Instead, `View::ImageProxy` and `View::BlobProxy` are provided.
* `MVEFileMeta` is gone. Instead, `View::MetaData` is provided which features a more flexible key/value management.
* Load and save functions changed names. Example: `load_mve_file()` -> `load_view()`.
* Data embeddings are now called BLOBs.
* `add_image()` and `add_blob()` are removed. Use `set_image()` and `set_blob()` instead.

## 2013-09-30 -- Renaming of library files ##

The purpose of this change is to rename files according to a new naming scheme. The scheme uses lowercase file names with underscores to separate words. This changes a majority of the include files. Code that includes MVE files can automatically be fixed using the following Perl script: [mve_fix_includes.pl](misc/mve_fix_includes.pl)