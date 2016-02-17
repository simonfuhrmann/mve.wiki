> [Wiki Home](Home) ▸ [[MVE Users Guide]] ▸ **Build Instructions for OS X**

## General build instructions

* Install MacOSX Command Line Tools for XCode (from https://developer.apple.com/downloads/)
* Install homebrew (from http://mxcl.github.com/homebrew/)
 * `brew install git libpng jpeg libtiff qt5`
* Clone MVE repository
 * `git clone git://github.com/simonfuhrmann/mve.git`
* Build MVE and UMVE
 * `cd mve; make`
 * `cd apps/umve; qmake; make; ./umve`

## Toubleshooting

* `libgomp` not found?
 * Remove the `OPENMP=-fopenmp` line from `Makefile.inc`
 * Alternative: Temporary `export OPENMP=""` in your shell
* Problems with `qmake`?
 * Use `brew link --force qt5` or try `brew linkapps qt5`
 * Add `/usr/local/bin` and/or `/usr/local/opt/qt5/bin` to `/etc/paths` 
 * Maybe add `/usr/local/opt/qt5/lib` to your `LIBRARY_PATH`