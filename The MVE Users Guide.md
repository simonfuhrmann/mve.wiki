> [Wiki Home](Home) ▸ **The MVE Users Guide**

## Building MVE and UMVE ##

Building is a two step process:

1. <b>Building the libraries.</b> In order to build the libraries, type `make` in the base path or in the `libs/` directory. Note that the "ogl" library is required for UMVE, but most applications do not require that library. (In fact, as of now, only UMVE requires this library.) Building this library will fail on systems without OpenGL, and this is fine as long as "ogl" is not required.
2. <b>Building applications.</b> Applications need to be build manually by typing `make` in the corresponding directory of the application. For some applications (like UMVE), `qmake` is used as build system. In these cases type `qmake` followed by `make` to build the application.

Requirements to compile and run MVE or UVME are:

* libjpeg (for MVE, http://www.ijg.org/)
* libpng (for MVE, http://www.libpng.org/pub/png/libpng.html)
* libtiff (for MVE, http://www.libtiff.org/)
* OpenGL (for libogl in MVE and UMVE)
* Qt 4 or 5 (for UMVE, http://qt.nokia.com)

To conclude, building and executing under Linux and OSX is as easy as:

    <download and untar>
    # cd mve
    # make -j6
    # cd apps/umve/
    # qmake && make -j6
    # ./umve

See also [[Build Instructions for OS X]] and [[Build Instructions for Windows]].

### Troubleshooting ###

* If UMVE does not show icons, SVG support for Qt is missing. Search for packages like "libqt5svg5", "qt5-qtsvg", etc...

## Running UMVE ##

MVE is bundled with a few applications. Most of these applications operate on MVE scenes, which need to be created beforehand. MVE scenes may be created using the `makescene` application, see Creating Datasets below. Other applications can be executed without a scene, such as the "meshconvert" application. However, there is lots of functionality in the libraries which is not directly accessible via applications.

UMVE is the QT-based GUI front-end application for easy management of scenes, and requires `qmake` for the building process. Note that also UMVE does not support creation of scenes. Use "makescene" for that.

Apart from UMVE, most time-consuming operations are also available as console applications and can be executed on systems without graphical user interface. One example is "dmrecon", which is the command line tool for MVS reconstruction.

## Installing MVE ##

Currently, there is no install procedure.

MVE apps do not depend on any external files. UMVE only requires access to the shaders, and expects these files in the "shader" directory located next to the binary. If shaders cannot be loaded from the file system, built-in fallback shaders are used.

## Creating Datasets ##

The MVE libraries as well as UMVE are designed to work on MVE datasets. An MVE dataset is simply a directory, that contains another `views/` directory with `.mve` files. Additionally, an optional bundle file `synth_0.out` may be located in the dataset directory. This bundle file (either in Photosynther or Noah Bundler format) is only used to retrieve the SfM points. Some algorithms, such as MVS algorithms, require these points as well as the associated tracks (i.e. a list of views in which a point is visible).

The `makescene` command line application, which is part of the MVE distribution, can be used to import unregistered images or the output of a few third party SfM applications (see [[Third Party Bundles]] for details). Another method to import unregistered images is to use `UMVE`.

There are other ways to create MVE datasets. The most flexible but also most involved method is to use the MVE API. This involves creating the dataset directory, the `views/` directory, optionally creating or copying the bundle file, and implementing a program that creates the views with the help of the `mve::View` class. You may want to look at the `makescene` application code and the API level documentation (see below).

## Reconstruction Pipeline ##

Reconstructing datasets with MVE is usually done with the provided command line applications. Run any command line application without arguments for a documentation of the arguments.

* `apps/sfmrecon/sfmrecon SCENE_DIR` runs Structure-from-Motion on the input images (this step can be omitted if a third party SfM output has been imported).
* `apps/dmrecon/dmrecon -s2 SCENE_DIR` runs Multi-View Stereo and reconstructs one depth map for every image in the scene. The `-s2` argument instructs MVS to reconstruct at scale 2, i.e. two times half-sized images. It is rarely useful to reconstruct at full resolution as it will produce less complete depth maps with more noise at a highly increased processing time.
* `apps/scene2pset/scene2pset -ddepth-L2 -iundist-L2 -n -c -s SCENE_DIR pointset.ply` creates a huge point could by taking every sample from every depth map. The `-d` argument specifies the depth map to use, `-i` specifies the color image to color the point cloud, `-n -c -s` instructs the application to also generate normals, confidences and scale values for every sample. This is required for FSSR, the surface reconstruction application.

The resulting point cloud can be used for surface reconstruction with [FSSR](http://www.gris.informatik.tu-darmstadt.de/projects/floating-scale-surface-recon/). See the project website for usage information.

## Contributions and Licensing ##

You are welcome to send in contributions to MVE that add new functionality or fix bugs. By submitting code to MVE, you consent that all contributions will be published under the same license as MVE (see COPYING.txt for details), and all contributed code is up to future changes in licensing or licensing to third parties on an individual basis. If you want to license the code for commercial purposes, please get in contact with us.