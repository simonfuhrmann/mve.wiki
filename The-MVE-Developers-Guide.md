## Developing with MVE ##

Just a few notes on developing MVE itself.

MVE uses [Doxygen](http://www.stack.nl/~dimitri/doxygen/) as API level documentation tool. In order to build the docs, you need to have Doxygen installed on your system. To generate the API documentation, use the following commands (note the subtle but important distinction between doc and docs).

    # cd mve
    # make doc
    # webbrowser docs/doxygen.html

Developing library functionality: MVE uses [Google's testing framework](https://code.google.com/p/googletest/) for unit tests, these files are prefixed with `_gtest_*` and can be built with `make gtest`. Regular test files (with a `main()` function) are prefixed with `_test*` and can be built using `make test`. All files starting with `_` are not built and linked when compiling the libraries.
