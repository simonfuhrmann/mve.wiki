> [Wiki Home](Home) ▸ [[The MVE Developers Guide]] ▸ **Support and Updates**

## 2013-09-30 -- Renaming of library files ##

The purpose of this change is to rename files according to a new naming scheme. The scheme uses lowercase file names with underscores to separate words. This changes a majority of the include files. Code that includes MVE files can automatically be fixed using the following Perl script: [mve_fix_includes.pl](misc/mve_fix_includes.pl)