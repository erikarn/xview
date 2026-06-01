# To build (but wait, you need the headers!)

$ gmake autoclean
$ gmake xviewauto

This'll fail due to missing headers.  Sigh.

# Missing headers

This puts the build stuff in ../build/, and the build system expects
all the headers to be there.

You need to do this by doing "gmake install" in every subdirectory
of xview/lib/ to populate that directory.

Something like

( cd xview/lib/libolgx  && gmake install )
( cd xview/lib/pixrect && gmake install )

cd xview/lib/libxview
for i in `ls` ; do ( cd ${i} && gmake install ) ; done
cd ..

Then the build instructions will work. Well, "work". I don't have it
finishing building just yet.


