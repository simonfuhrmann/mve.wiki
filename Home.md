> **Wiki Home**

## Welcome to the MVE wiki! ##

The Multi-View Environment is an effort to ease the work with multi-view datasets and to support the development of algorithms based on multiple views, such as Multi-View Stereo or Photometric Stereo. The project is initiated and maintained by [Michael Goesele's research group](http://www.gris.tu-darmstadt.de/research/captreal/index.en.htm) at the [TU Darmstadt](http://www.tu-darmstadt.de/index.en.jsp).

For further documentation, refer to these Wiki pages.

* [[The MVE Users Guide]] (Building, running, licensing, etc.)
* [[The MVE Developers Guide]] (API docs, unit tests, etc.)
* [[The MVE File Format]] (Scene format, .mve file format)
* The [[Math Cookbook]] (Camera conventions, etc.)

## Features ##

MVE provides an API for management of scenes. A scene is composed of a set of views and each view describes an image viewport with associated camera parameters, images of various data type, and generic (binary) data. MVE implements a multi-view stereo algorithm based on [&#91;GSC+07&#93;](http://www.gris.informatik.tu-darmstadt.de/~mgoesele/projects.html#MVSCPC), and a front-end application called [[UMVE]].

MVE is written in C++ and consists of a set of efficient, cross-platform and easy-to-use libraries. The code runs on Linux, MacOS X, Windows and others. MVE has minimal dependencies on external libraries: It depends on [libpng](http://www.libpng.org/pub/png/libpng.html), [libjpeg](http://www.ijg.org/) and [libtiff](http://www.libtiff.org/). A front-end [QT](http://qt-project.org/)-based application called [[UMVE]] — the Ultimate MVE — is built on top of these libraries, for intuitive management of the multi-view datasets.

The MVE libraries support the following features:

* A view container to aggregate per-view attributes (such as camera parameters), images of arbitrary size and type, and arbitrary data embeddings.
* Scene management which aggregates multiple views.
* An incremental Structure-from-Motion system.
* A Multi-View Stereo library implementing the reconstruction algorithm from [&#91;GSC+07&#93;](http://www.gris.informatik.tu-darmstadt.de/~mgoesele/projects.html#MVSCPC).
* Image data type with loaders, writers and various image processing tools. Supported file types are PNG, JPG, TIFF, PFM and PPM.
* Mesh data type with loaders, writers and various mesh processing tools. Supported file types are OFF, PLY and PBRT.
* Various cross-platform routines, such as argument parser, timer, string processing, tokenizer, INI-file parser, endian conversion, threads and mutex, smart pointer, file system abstraction, atomic operations, sleep, ...
* Some mathematical data types (e.g. matrix, vector, quaternion) and routines (e.g. geometric predicates).
* A simple OpenGL abstraction for rapid OpenGL 3+ visualization.

The UMVE application supports the following features:

* Inspection of the scene and the 3D structure.
* Inspection and management of the views and the image embeddings.
* Loading and rendering of triangle meshes.
* Triangulation of depth maps.

Note: MVE supports [[Structure from Motion]] scene reconstruction from a set of input photographs. Additionally, it also supports SfM import from external applications, such as [Noah Snavely's Bundler](http://phototour.cs.washington.edu/bundler/), [VisualSfM](http://ccwu.me/vsfm/) and [OpenMVG](http://imagine.enpc.fr/~moulonp/openMVG/). The bundler output can be converted to an MVE scene using the `makescene` command line application, which is included in the distribution.

Note: MVE does not yet include code to create a global surface mesh by combining several depth maps. Please refer to code provided with the following papers:

* [Floating Scale Surface Reconstruction](http://www.gris.informatik.tu-darmstadt.de/projects/floating-scale-surface-recon/)<br/>
  Simon Fuhrmann and Michael Goesele<br/>
  In: ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH 2014), Vancouver, Canada, 2014.
* [Surface Reconstruction from Multi-Resolution Sample Points](http://www.gris.informatik.tu-darmstadt.de/projects/multires-surface-recon/)<br/>
  Patrick Mücke, Ronny Klowsky and Michael Goesele<br/>
  In: Proceedings of Vision, Modeling, and Visualization (VMV 2011), Berlin, Germany, October 4-6, 2011.
* [Fusion of Depth Maps with Multiple Scales](http://www.gris.informatik.tu-darmstadt.de/projects/multiscale-depthmap-fusion/)<br/>
  Simon Fuhrmann and Michael Goesele<br/>
  In: ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH Asia 2011), Hong Kong, China, 2011.

## Datasets ##

A few example datasets can be found [here](http://www.gris.informatik.tu-darmstadt.de/projects/multiview-environment/datasets.html).

## Contact and License ##

The code is distributed under the GPL v3 license. If you want to license the code for commercial purposes, like incorporating parts of it into a propritary project or link against our libraries without the restrictions imposed by the GPL, please get in contact with us. For further information, please see the User's Guide and the `COPYING.txt` file which is contained in the code distribution.

The code on this website is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. A copy of the GNU General Public License is available at http://www.gnu.org/copyleft/gpl.html. This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.