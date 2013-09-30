> [Wiki Home](Home) ▸ [[The MVE Developers Guide]] ▸ **Support and Updates**

## 2013-09-30 -- Renaming of library files ##

The purpose of this change is to rename files according to a new naming scheme. The scheme uses lowercase only and underscores to separate words. This changes a majority of all include files. Code that includes MVE libraries can automatically be fixed using the following Perl script: [mve_fix_includes.pl](misc/mve_fix_includes.pl)