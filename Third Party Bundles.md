> [Wiki Home](Home) ▸ [[The MVE Users Guide]] ▸ Third Party Bundles

The `makescene` application, which is part of the MVE framework, can import from a few third party bundler formats. These formats are:

* [VisualSFM](http://ccwu.me/vsfm/)
* [OpenMVG](http://imagine.enpc.fr/~moulonp/openMVG/)
* [Noah Bundler](http://www.cs.cornell.edu/~snavely/bundler/)
* Photosynther (not publicly available)

In the following are a few notes how to compile and run third party applications.

# VisualSFM
A VisualSFM binary is available from [Changchang Wu's Website](http://ccwu.me/vsfm/). After a successful SfM reconstruction, the bundle can be exported using the menu `SfM -> Extra Functions -> Save Compact NVM`.

# OpenMVG
In order to compile OpenMVG, the following procedure has been successfully used:

```bash
git clone --recursive https://github.com/openMVG/openMVG.git
cd openMVG
mkdir build
cd build
cmake -DCMAKE_BUILD_TYPE=RELEASE . ../src/
make -j12```

