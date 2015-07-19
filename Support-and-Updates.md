> [Wiki Home](Home) ▸ [[MVE Developers Guide]] ▸ **Support and Updates**

## 2015-07-19 -- New `mve::View` API ##

The `mve::View` class has been completely redesigned. Each view is now represented using one directory in the file system instead of just a single file. The API has not been not significantly changed:

* `MVEFileProxy` is gone. Instead, `View::ImageProxy` and `View::BlobProxy` are provided.
* `MVEFileMeta` is gone. Instead, `View::MetaData` is provided which features a more flexible key/value management.
* Load and save functions changed names. Example: `load_mve_file()` -> `load_view()`.
* Data embeddings are now called BLOBs.
* `add_image()` and `add_blob()` are removed. Use `set_image()` and `set_blob()` instead.

## 2015-07-16 -- Replacing `util::RefPtr` with `std::shared_ptr` ##

The MVE implementation of `util::RefPtr` has been replaced with the C++11 implementation `std::shared_ptr`. The C++ pointer does not allow implicit casts between pointers in the inheritance hierarchy , and an explicit cast is necessary. Consider the following example, where `duplicate()` returns a `mve::BaseImage::Ptr`.

    // The following will fail now because ImageBase::Ptr cannot be converted to FloatImage::Ptr.
    FloatImage::Ptr image = float_image->duplicate();
    // The following explicitly casts ImageBase::Ptr to FloatImage::Ptr.
    FloatImage::Ptr image = std::dynamic_pointer_cast<FloatImage>(float_image->duplicate());

Bottom line: Code that converts between image types down the hierarchy must use explicit casts!

## 2013-09-30 -- Renaming of library files ##

The purpose of this change is to rename files according to a new naming scheme. The scheme uses lowercase file names with underscores to separate words. This changes a majority of the include files. Code that includes MVE files can automatically be fixed using the following Perl script: [mve_fix_includes.pl](misc/mve_fix_includes.pl)