> **Wiki Home** 

[![Build Status](https://travis-ci.org/simonfuhrmann/mve.svg?branch=master)](https://travis-ci.org/simonfuhrmann/mve)

## ![Warning](http://kmgerich.com/archive/images/warning-small.png) View Format Changed! ![Warning](http://kmgerich.com/archive/images/warning-small.png) ##

**With the release of MVE 2, the view file format has changed.** Previously, each view was stored in a single file. In the new format, every view is a directory containing one file for each embedding, and a meta data file with key/value pairs. The `viewupgrade` app can be used to upgrade your datasets to the new format. Be sure to make backups of important data! See [[MVE File Format]] for more details on the new format.

## Welcome to the MVE wiki! ##

The Multi-View Environment is an effort to ease the work with multi-view datasets and to support the development of algorithms based on multiple views, such as Multi-View Stereo or Photometric Stereo. The project is initiated and maintained by [Michael Goesele's research group](http://www.gris.tu-darmstadt.de/research/captreal/index.en.htm) at the [TU Darmstadt](http://www.tu-darmstadt.de/index.en.jsp).

For further documentation, refer to these Wiki pages.

* The [[MVE Users Guide]] (Building, running, licensing, etc.)
* The [[MVE Developers Guide]] (API docs, unit tests, etc.)
* The [[MVE File Format]] (File system layout of a scene)
* The [[Math Cookbook]] (Camera conventions, etc.)

## Features ##

MVE provides an API for management of scenes. A scene is composed of a set of views and each view describes an image viewport with associated camera parameters, images of various data type, and generic (binary) data. MVE also implements an incremental [[Structure from Motion]] system, a [[Multi-View Stereo]] algorithm based on [&#91;GSC+07&#93;](http://www.gris.informatik.tu-darmstadt.de/~mgoesele/projects.html#MVSCPC), and a user interface called [[UMVE]].

MVE is written in C++ and consists of efficient, cross-platform and easy-to-use libraries. The code runs on Linux, MacOS X, Windows and others. MVE has minimal dependencies on external libraries: It depends on [libpng](http://www.libpng.org/pub/png/libpng.html), [libjpeg](http://www.ijg.org/) and [libtiff](http://www.libtiff.org/). A front-end [Qt](http://qt-project.org/)-based application called [[UMVE]] — the Ultimate MVE — is built on top of these libraries, for inspection of the datasets.

The MVE libraries support the following features:

* A view container to aggregate per-view attributes (such as camera parameters), images of arbitrary size and type, and arbitrary data embeddings.
* Scene management which aggregates multiple views.
* An incremental Structure-from-Motion system, plus support to import from external applications such as [Noah Snavely's Bundler](http://phototour.cs.washington.edu/bundler/), [VisualSfM](http://ccwu.me/vsfm/) and [OpenMVG](http://imagine.enpc.fr/~moulonp/openMVG/), using the `makescene` application.
* A Multi-View Stereo library implementing [&#91;GSC+07&#93;](http://www.gris.informatik.tu-darmstadt.de/~mgoesele/projects.html#MVSCPC).
* Image data type with loaders, writers and processing tools. Supported file types are PNG, JPG, TIFF, PFM and PPM.
* Mesh data type with loaders, writers and processing tools. Supported file types are OFF, PLY and PBRT.
* Various cross-platform routines, such as argument parser, timer, string processing, tokenizer, INI-file parser, endian conversion, threads and mutex, smart pointer, file system abstraction, atomic operations, sleep, ...
* Mathematical data types (e.g. matrix, vector, quaternion) and routines (e.g. geometric predicates).
* A simple OpenGL abstraction for rapid OpenGL 3+ visualization.

The UMVE application supports the following features:

* Inspection of the scene and the 3D structure.
* Inspection and management of the views and the image embeddings.
* Loading and rendering of triangle meshes.
* Triangulation of depth maps.

Rudimentary Python bindings are available [here](https://github.com/davll/py-mve).

Note: MVE does not yet include code to create a global surface mesh by combining several depth maps. Please refer to the code available here: [Floating Scale Surface Reconstruction](http://www.gris.informatik.tu-darmstadt.de/projects/floating-scale-surface-recon/).

## Datasets ##

A few example datasets can be found [here](http://www.gris.informatik.tu-darmstadt.de/projects/multiview-environment/datasets.html).

## Contact and License ##

All source files are distributed under the BSD 3-Clause License unless otherwise noted in the source file. Some files are distributed under the GPL 3 license, and programs that include or link to those files are subject to the GPL 3 license as well.If you want to license those files for commercial purposes, like incorporating parts of it into a proprietary project or link against our libraries without the restrictions imposed by the GPL, please get in contact with us. For further information, please see the User's Guide and the `COPYING.txt` file which is contained in the code distribution.

A copy of the GNU General Public License is available at http://www.gnu.org/copyleft/gpl.html. This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.