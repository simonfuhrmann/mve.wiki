#! /usr/bin/perl

use strict;
use warnings;

use File::Find;

my %table = (
    "math/beziercurve.h" => "math/bezier_curve.h",
    "math/jacobisolver.h" => "math/jacobi_solver.h",
    "math/matrixtools.h" => "math/matrix_tools.h",
    "math/octreetools.h" => "math/octree_tools.h",

    "mve/bundlefile.cc" => "mve/bundle_file.cc",
    "mve/bundlefile.h" => "mve/bundle_file.h",
    "mve/imagebase.h" => "mve/image_base.h",
    "mve/imagecolor.h" => "mve/image_color.h",
    "mve/imagedrawing.h" => "mve/image_drawing.h",
    "mve/imageexif.cc" => "mve/image_exif.cc",
    "mve/imageexif.h" => "mve/image_exif.h",
    "mve/imagefile.cc" => "mve/image_io.cc",
    "mve/imagefile.h" => "mve/image_io.h",
    "mve/imagetools.cc" => "mve/image_tools.cc",
    "mve/imagetools.h" => "mve/image_tools.h",
    "mve/marchingcubes.h" => "mve/marching_cubes.h",
    "mve/marchingtets.h" => "mve/marching_tets.h",
    "mve/meshtools.cc" => "mve/mesh_tools.cc",
    "mve/meshtools.h" => "mve/mesh_tools.h",
    "mve/offfile.cc" => "mve/mesh_io_off.cc",
    "mve/offfile.h" => "mve/mesh_io_off.h",
    "mve/pbrtfile.cc" => "mve/mesh_io_pbrt.cc",
    "mve/pbrtfile.h" => "mve/mesh_io_pbrt.h",
    "mve/plyfile.cc" => "mve/mesh_io_ply.cc",
    "mve/plyfile.h" => "mve/mesh_io_ply.h",
    "mve/trianglemesh.cc" => "mve/mesh.cc",
    "mve/trianglemesh.h" => "mve/mesh.h",
    "mve/vertexinfo.cc" => "mve/mesh_info.cc", # Todo
    "mve/vertexinfo.h" => "mve/mesh_info.h",

    "ogl/cam2d.cc" => "ogl/camera_2d.cc",
    "ogl/cam2d.h" => "ogl/camera_2d.h",
    "ogl/camtrackball.cc" => "ogl/camera_trackball.cc",
    "ogl/camtrackball.h" => "ogl/camera_trackball.h",
    "ogl/keysyms.h" => "ogl/key_symbols.h",
    "ogl/meshrenderer.cc" => "ogl/mesh_renderer.cc",
    "ogl/meshrenderer.h" => "ogl/mesh_renderer.h",
    "ogl/rendertools.cc" => "ogl/render_tools.cc",
    "ogl/rendertools.h" => "ogl/render_tools.h",
    "ogl/shaderprogram.cc" => "ogl/shader_program.cc",
    "ogl/shaderprogram.h" => "ogl/shader_program.h",
    "ogl/vertexarray.cc" => "ogl/vertex_array.cc",
    "ogl/vertexarray.h" => "ogl/vertex_array.h",
    "ogl/vertexbuffer.cc" => "ogl/vertex_buffer.cc",
    "ogl/vertexbuffer.h" => "ogl/vertex_buffer.h",

    "util/alignedmemory.h" => "util/aligned_memory.h",
    "util/filesystem.cc" => "util/file_system.cc",
    "util/filesystem.h" => "util/file_system.h",
    "util/frametimer.h" => "util/frame_timer.h",
    "util/refptr.h" => "util/ref_ptr.h",
    "util/threadlocks.h" => "util/thread_locks.h",
);

# Fix files specified as argument
sub fix_files
{
    find(sub {
        return unless /\.(cc|cpp|h)$/;
        my $fn = $_;
        my $tmpfn = $fn . '.fixup';

        print "Fixing file $fn\n";
        open(my $infh, '<', $fn);
        open(my $outfh, '>', $tmpfn);

        while (<$infh>) {
            foreach my $key (keys %table)
            {
                s/(^\s*#\s*include\s*["<])$key([">].*)$/$1$table{$key}$2/;
            }
            print $outfh $_;
        }

        close($infh);
        close($outfh);

        rename $tmpfn, $fn;
    }, @ARGV);
}

# Makes sure that all files exist!
sub check_file_table
{
    my $errors = 0;
    foreach my $key (keys %table)
    {
        print "Checking $key -> $table{$key}...\n";
        if (!-f $key or !-w $key)
        {
            print "  ERROR: File $key does not exist!\n";
            $errors = 1;
        }

        if (-e $table{$key})
        {
            print "  ERROR: Target file $table{$key} already exists!\n";
            $errors = 1;
        }
    }

    if ($errors)
    {
        print "ERROR: Files errors occurred. Exiting.\n";
        exit(1);
    }
}

# Actually rename all MVE files
sub rename_files
{
    foreach my $key (keys %table)
    {
        print "Renaming $key -> $table{$key}\n";
        system "git mv $key $table{$key}";
    }
}

if ($#ARGV >= 0 and $ARGV[0] eq "--rename")
{
    check_file_table();
    rename_files();
}
else
{
    if ($#ARGV < 0)
    {
        print "Error: Specify files or directories to fix!\n";
        exit(1);
    }

    fix_files();
}

