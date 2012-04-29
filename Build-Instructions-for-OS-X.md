* Installed Git
 * Downloaded from http://git-scm.com/
* Installed MacOS X Developer Tools (latest Command Line Tools for XCode)
 * Downloaded from https://developer.apple.com/downloads/
* Installed homebrew
 * Downloaded from http://mxcl.github.com/homebrew/
 * Installed packages libjpeg, libtiff, glew (for OpenGL)
* Installed Qt (for UMVE)
 * Downloaded from http://qt.nokia.com/downloads
 * Selected only QtCreator and latest Qt 4.8 libraries
 * Added qmake to $PATH: export PATH=$PATH:$HOME/QtSDK/Desktop/Qt/474/gcc/bin/
* Got MVE: git clone git://github.com/simonfuhrmann/mve.git
 * Added include path -I/usr/X11/include to libs/mve/Makefile (for libpng)
 * Added linker path -L/usr/X11/lib to apps/umve/umve.pro in LIBS variable (for libpng)
 * Added QMAKE_LIBDIR_QT = ${HOME}/QtSDK/Desktop/Qt/4.8.1/gcc/lib/ (removing QMAKE_LIBDIR_QT may also work) 
* Build MVE and UMVE
 * cd mve; make
 * cd apps/umve; qmake; make