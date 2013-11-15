> [Wiki Home](Home) ▸ [[The MVE Developers Guide]] ▸ Code Example: Create a view from images

```c++
#include "mve/image.h"
#include "mve/image_io.h"
#include "mve/view.h"

int
main (void)
{
	// Load images.
	mve::ByteImage::Ptr img1, img2;
	img1 = mve::image::load_file("/tmp/image_0000.jpg");
	img2 = mve::image::load_file("/tmp/undistorted_0000.png");

	// Add images to view and save.
	mve::View::Ptr view = mve::View::create();
	view->add_image("original", img1);
	view->add_image("undistorted", img2);
	view->save_mve_file_as("/tmp/view.mve");

	return 0;
}
```