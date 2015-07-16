> [Wiki Home](Home) ▸ [[The MVE Developers Guide]] ▸ **Support and Updates**

## 2015-07-16 -- Replacing util::RefPtr with std::shared_ptr ##

The MVE implementation of `util::RefPtr` has been replaced with the C++11 implementation `std::shared_ptr`. The implementation is different in that it does not allow the implicit casts between pointers, and an explicit cast may be necessary. Consider the following example, where `duplicate()` returns a `mve::BaseImage::Ptr`.

    // The following will fail now because ImageBase::Ptr cannot be converted to FloatImage::Ptr.
    FloatImage::Ptr image = float_image->duplicate();
    // The following explicitly casts ImageBase::Ptr to FloatImage::Ptr.
    FloatImage::Ptr image = std::dynamic_pointer_cast<FloatImage>(float_image->duplicate());

Bottom line: Code that converts between image types down the hierarchy must use explicit casts!

## 2013-09-30 -- Renaming of library files ##

The purpose of this change is to rename files according to a new naming scheme. The scheme uses lowercase file names with underscores to separate words. This changes a majority of the include files. Code that includes MVE files can automatically be fixed using the following Perl script: [mve_fix_includes.pl](misc/mve_fix_includes.pl)