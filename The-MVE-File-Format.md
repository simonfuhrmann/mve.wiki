> [Wiki Home](Home) ▸ **The MVE File Format**

## The Scene Format ##

MVE associates scenes with directories in the file system. The name of the directory is treated as the name of the scene. Views are stored inside `.mve` files in a sub-directory `views/` in the scene directory. Scene structure, e.g. [[Structure from Motion]] points, is read from a file which is historically called `synth_0.out` in the scene directory. The user is free to create further files and directories for own purposes.

* `scene-name/`
* `scene-name/synth_0.out`
* `scene-name/views/`
* `scene-name/views/view_0000.mve`
* `scene-name/views/view_0001.mve`
* and so on.

The format of these files is now described in more detail.

## The MVE File Format ##

MVE files contain a file format to store views for the [[Multi View Environment]]. Each file is a multi-object container and may contain images of arbitrary size and data type, and data embeddings for arbitrary (binary) data, for example to store EXIF tags. A view also contains meta data described using a set of pre-defined key/value pairs.

### File Signature ###

The file signature (first bytes in the file) is the hex byte values <code>89 4D 56 45 0A</code>.

* `89`: Has the high bit set to discriminate from text files.
* `4D 56 45`: The letters ''MVE'' in ASCII to discriminate the file in a text editor.
* `0A`: A Unix newline character.

### Headers ###

The headers specify both meta data and how the image and data chunks, called <i>embeddings</i>, are organized. One header is defined on a single line, each line ends with a UNIX newline `0A`.

* `id ID`: Declares the view ID.
* `name NAME`: Specifies a name for the view.
* `camera-ext PARAMS`: Specifies the extrinsic camera parameters for the view.
* `camera-int PARAMS`: Specifies the intrinsic camera parameters for the view.
* `image NAME WIDTH HEIGHT CHANNELS TYPE`: Declares an image embedding.
* `data NAME SIZE`: Declares an arbitrary data embedding.
* `end_headers`: Indicates that there are no more headers.

The `camera-ext`, `camera-int` and `name` header must appear at most once. There may be any amount of `image` and `data` embeddings. Headers are finalized with `end_headers`. Typical image embeddings are "original", "undistorted" or "depthmap". Typical data embeds are: "exif".

The `ID` field is a unique numeric identifier for the view within the scene. `NAME` is a unique alpha-numeric identifier within the view (may contain special characters but no white spaces). `WIDTH`, `HEIGHT`, `CHANNELS` and `SIZE` are unsigned integers values. The field `TYPE` referes to one of `uint8`, `uint16`, `sint32`, `float` and `double`. The extrinsic and intrinsic camera parameters `PARAM` are defined as follows:

* `camera-ext TRANS_X TRANS_Y TRANS_Z ROT_1 ROT_2 ROT_3 ROT_4 ROT_5 ROT_6 ROT_7 ROT_8 ROT_9`
* `camera-int FOCAL_LENGTH RAD_DISTORT_1 RAD_DISTORT_2 PIXEL_ASPECT PRINCIPAL_POINT_X PRINCIPAL_POINT_Y`

The 3x3 rotation matrix `ROT` represents the world-to-camera rotation matrix is given in row-wise order. The only required intrinsic parameter is the focal length. See [[MVE Math Cookbook]] for details how these parameters are used. 

### Embeddings ###

All embeddings (images and data) need to be declared in the file headers. Embeddings appear in declaration order. Embeddings are introduced with the keyword `embedding`, their NAME, and size in bytes, separated by exactly one space character `0x32`, and an ending newline character `0x0A`. The data (possibly binary) follows in the next line. For example

````
embedding thumbnail 32400
[...data here...]
````

Image data is organized in interleaved order (rather than in planar order). This means a typical RGB image is stored as "RGBRGBRGB..." rather than "RRR...GGG...BBB...". Data embeddings may contain arbitrary (binary) data. For simplicity reasons, internally data embeddings are handled as images with `width` set to byte size, `height` and `channels` set to 1 with `uint8` data type.

### Compression ###

Compression is currently not supported. MVE files are stored uncompressed for fast seeking inside the file, and to direct-write embeddings that have changed directly to the correct position into the file. A few notes on a potential compression feature:

* A compression library needs seeking support within the file.
* [ZLIB](http://www.zlib.net/) cannot be used for compression, since `gzseek()` is not optimized and may process/read all data between the current position and seek position.
* [Eet](http://trac.enlightenment.org/e/wiki/Eet) may be a better candidate library for on-the-fly compression/decompression.

## The SfM File Format ##

TODO

## Inter-Process Synchronization ##

TODO