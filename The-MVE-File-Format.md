> [Wiki Home](Home) ▸ **The MVE File Format**

## The Scene Format ##

MVE associates scenes with directories in the file system. The name of the directory is treated as the name of the scene. Views are stored inside `.mve` files in a sub-directory `views/` in the scene directory. Scene structure, e.g. [SfM](Structure from Motion) points, is read from a file which is historically called `synth_0.out` in the scene directory. The user is free to create further files and directories for own purposes.

* `scene-name/`
* `scene-name/synth_0.out`
* `scene-name/views/`
* `scene-name/views/view_0000.mve`
* `scene-name/views/view_0001.mve`
* and so on

For format of these files is now described in more detail.

## The MVE File Format ##

TODO

## The SfM File Format ##

TODO

## Inter-Process Synchronization ##

TODO