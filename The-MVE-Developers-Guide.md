> [Wiki Home](Home) ▸ **The MVE Developers Guide**

## Doxygen API Level Documentation ##

MVE uses [Doxygen](http://www.stack.nl/~dimitri/doxygen/) as API level documentation tool. In order to build the docs, you need to have Doxygen installed on your system. To generate the API documentation, use the following commands (note the subtle but important distinction between doc and docs).

    # cd mve
    # make doc
    # webbrowser docs/doxygen.html

## Hacking MVE ##

MVE has a strict style policy. Please look at [[The MVE Coding Style]] for information. When changes to MVE have an impact on already developed code, we may provide to fix affected code in an automated way here: [[Support and Updates]].

## Testing with GoogleTest ##

MVE uses [Google's testing framework](https://code.google.com/p/googletest/) for unit tests, these files are prefixed with `_gtest_*` and can be built with `make gtest`. Regular test files (with a `main()` function) are prefixed with `_test*` and can be built using `make test`. All files starting with `_` are not built and linked when compiling the libraries.

Compile and prepare GoogleTest in the following way:
* Download a copy of [Google's testing framework](https://code.google.com/p/googletest/).
* Export the environment variable `GTEST_PATH` and point to the gtest directory.
* `cd $GTEST_PATH/make` and run `make`. This compiles the test framework which is used for linking.