This is the Multi-View Environment user's guide. It documents building, installation and a few other topics.

## Building MVE and UMVE ##

Building is a two step process:

1. <b>Building the libraries.</b> In order to build the libraries, type make in the base path or in the libs/ directory. Note that the "ogl" library is required for UMVE, but most applications do not require that library. (In fact, as of now, only UMVE requires this library.) Building this library will fail on systems without OpenGL, but this is fine as long as only applications not requiring "ogl" are built afterwards.
2. <b>Building applications.</b> Applications need to be build manually by typing make in the corresponding directory of the application. For some applications, qmake is used as build system. In these cases, such as for UMVE, type qmake followed by make to build the application.

Requirements to compile and run MVE or UVME are:

* libjpeg (for MVE, http://www.ijg.org/)
* libpng (for MVE, http://www.libpng.org/pub/png/libpng.html)
* libtiff (for MVE, http://www.libtiff.org/)
* OpenGL (for libogl in MVE and UMVE)
* QT 4 (for UMVE, exact version unknown, http://qt.nokia.com

To conclude, building and executing under Linux and OSX is as easy as:

    <download and untar>
    # cd mve
    # make
    # cd apps/umve/
    # qmake && make -j6
    # ./umve

Building under MS Windows may work aswell. However, documenting this process is currently out of scope of this document.

## Running UMVE ##

MVE is bundled with a few applications. Most of these applications operate on MVE scenes, which need to be created beforehand. MVE scenes may be created using the `makescene` application, see Creating Datasets below. Other applications can be executed without a scene, such as the "meshconvert" application. However, there is lots of functionality in the libraries which is not directly accessible via applications.

UMVE is the QT-based GUI front-end application for easy management of scenes, and requires `qmake` for the building process. Note that also UMVE does not support creation of scenes. Use "makescene" for that.

Apart from UMVE, most time-consuming operations are also available as console applications and can be executed on systems without graphical user interface. One example is "dmrecon", which is the console version of the MVS reconstruction. The "mveshell" is a command line replacement for UMVE, but does not yet cover all of its functionality.

## Installing UMVE ##

Currently, there is no install procedure.

MVE as well as UMVE is not dependent on any external files (except the UMVE shaders). As such, you can easily install UMVE by copying the compiled binary file to any directory in your `$PATH`, or linking to it. Make sure that the `shader/` directory is located just next to the binary.

## Creating Datasets ##

The MVE libraries as well as UMVE are designed to work on MVE datasets. An MVE dataset is simply a directory, that contains another `views/` directory with `.mve` files. Additionally, an optional bundle file `synth_0.out` may be located in the dataset directory. This bundle file (either in Photosynther or Noah Bundler format) is only used to retrieve the SfM points. Some algorithm, such as MVS algorithms, may require these points as well as the associated tracks (i.e. in which views a point is visible in).

The most convenient method to create MVE datasets is to use the `makescene` command line application, which is part of the MVE distribution. The `makescene` application is able to import images only (i.e. unbundled images), which will result in uninitialized camera parameters. (Uninitialized cameras have a focal length of zero.) Additionally, `makescene` can import from the Noah Bundler and the Photosynther format. When importing a Bundle, the application can optionally import the original images (the default behaviour is to import the undistorted images only).

There are other ways to create MVE datasets. The most flexible but also most involved method is to use the MVE API. This involves creating the dataset directory, the `views/` directory, optionally creating or copying the bundle file, and implementing a program that creates the views with the help of the `mve::View` class. You may want to look at the `makescene` application code and the API level documentation (see below).

## Developing with MVE ##

Just a few notes on developing MVE itself.

MVE uses [Doxygen](http://www.stack.nl/~dimitri/doxygen/) as API level documentation tool. In order to build the docs, you need to have Doxygen installed on your system. To generate the API documentation, use the following commands (note the subtle but important distinction between doc and docs).

    # cd mve
    # make doc
    # webbrowser docs/doxygen.html

Developing library functionality: MVE uses [Google's testing framework](https://code.google.com/p/googletest/) for unit tests, these files are prefixed with `_gtest_*` and can be built with `make gtest`. Regular test files (with a `main()` function) are prefixed with `_test*` and can be built using `make test`. All files starting with `_` are not built and linked when compiling the libraries.

## Contributions and Licensing ##

You are welcome to send in contributions to MVE that add new functionality or fix bugs. Note that only contributions that meet the quality standards of the libraries are likely to go into our code base. However, be aware that all contributions will be published under MVE licensing model, that is the GPL 3 license and potentially other individual and commercial licenses. If you want to license the code for commercial purposes, please get in contact with us.

The libraries and applications has been developed by, or received contributions from the following persons (replace @gris with @gris.informatik.tu-darmstadt.de).

* Simon Fuhrmann (simon.fuhrmann@gris)
* Ronny Klowsky (ronny.klowsky@gris)
* Jens Ackermann (jens.ackermann@gris)
* Sebastian Koch (sebastian.koch@gris)
* Fabian Langguth (fabian.langguth@gris)