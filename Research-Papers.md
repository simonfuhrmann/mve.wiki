# Multi-View Stereo

MVE includes an implementation of Michael Goesele's Multi-View Stereo algorithm that computes dense, highly accurate depth maps even from uncontrolled image collections.

> **Multi-View Stereo for Community Photo Collections** — [Website](https://grail.cs.washington.edu/projects/mvscpc/)<br>
> Michael Goesele, Noah Snavely, Brian Curless, Hugues Hoppe and Steven M. Seitz<br>
> In: *Proceedings of ICCV 2007, Rio de Janeiro, Brasil, October 14-20, 2007.*<br>

Another MVS approach that works with MVE is available [on Github](https://github.com/flanggut/smvs).

> **Shading-aware Multi-view Stereo** — [Website](https://github.com/flanggut/smvs/)<br>
> F. Langguth and K. Sunkavalli and S. Hadap and M. Goesele<br>
> In: *Proceedings of the European Conference on Computer Vision, 2016, ECCC.*<br>


# Surface Reconstruction

MVE includes the Floating Scale Surface Reconstruction code to create a global surface mesh from dense MVS.

> **Floating Scale Surface Reconstruction** — [Paper, 11MB](http://www.simonfuhrmann.de/papers/sg2014-fssr.pdf)<br>
> Simon Fuhrmann and Michael Goesele<br>
> In: *ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH 2014), Vancouver, Canada, 2014.*

Related papers:

> **Surface Reconstruction from Multi-Resolution Sample Points**<br>
> Patrick Mücke, Ronny Klowsky and Michael Goesele<br>
> In: *Proceedings of Vision, Modeling, and Visualization (VMV 2011), Berlin, Germany, October 4-6, 2011.*

> **Fusion of Depth Maps with Multiple Scales** — [Paper, 9MB](http://www.simonfuhrmann.de/papers/sga2011-msdmfusion.pdf)<br>
> Simon Fuhrmann and Michael Goesele<br>
> In: *ACM Transactions on Graphics (Proceedings of ACM SIGGRAPH Asia 2011), Hong Kong, China, 2011.*

# Surface Texturing

A high-quality texture from the input images for the final mesh model can be generated using an approach described in this paper. Their code is based on MVE.

> **Let There Be Color! – Large-Scale Texturing of 3D Reconstructions**<br>
> Michael Waechter, Nils Moehrle and Michael Goesele<br>
> In: *Proceedings of European Conference on Computer Vision 2014, Zurich, Switzerland, 2014.*
