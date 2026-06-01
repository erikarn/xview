# Copyright (C) 2021-2026 olvwm.xview@gmail.com
# SPDX-License-Identifier: GPL-3.0-only

all : libs olvwm clients

install : install-libs install-olvwm install-clients

dep :
	bash -x install_deps
libs :
	(cd xview-3.2p1.4; bash Build-LinuxXView.bash libs)

install-libs :
	(cd xview-3.2p1.4; $(MAKE) SUBDIRS='lib' install)

olvwm :
	(cd xview-3.2p1.4; bash Build-LinuxXView.bash olvwm)

olvwmauto : olgxauto ../build/bin/olvwm

../build/bin/olvwm : xview-3.2p1.4/clients/olvwm-4.1/olvwm
	(cd xview-3.2p1.4/clients/olvwm-4.1 ; $(MAKE) install)

xview-3.2p1.4/clients/olvwm-4.1/olvwm : xview-3.2p1.4/clients/olvwm-4.1/Makefile
	(cd xview-3.2p1.4/clients/olvwm-4.1 ; $(MAKE))

install-olvwm :
	(cd xview-3.2p1.4/clients; $(MAKE) SUBDIRS='olvwm-4.1' install)

clients :
	(cd xview-3.2p1.4; bash Build-LinuxXView.bash clients)

install-clients :
	(cd xview-3.2p1.4; $(MAKE) SUBDIRS='clients' install)

xviewauto : olgxauto ../build/include/pixrect ../build/include/xview_private ../build/include/xview

../build/include/xview_private : xview-3.2p1.4/lib/libxview/setup
	(cd xview-3.2p1.4/lib/libxview ; ./setup)

../build/include/xview : xview-3.2p1.4/lib/libxview/Makefile
	(cd xview-3.2p1.4/lib/libxview ; $(MAKE) && $(MAKE) install)

olgxauto : ../build/lib/libolgx.so

../build/lib/libolgx.so : xview-3.2p1.4/lib/libolgx/.libs/libolgx.so
	(cd xview-3.2p1.4/lib/libolgx ; $(MAKE) install)

xview-3.2p1.4/lib/libolgx/.libs/libolgx.so : xview-3.2p1.4/lib/libolgx/Makefile ../build/include/olgx/olgx.h
	(cd xview-3.2p1.4/lib/libolgx ; $(MAKE))

xview-3.2p1.4/lib/libolgx/Makefile : xview-3.2p1.4/configure
	(cd xview-3.2p1.4 ; ./configure --prefix=$$(realpath ../../build))

xview-3.2p1.4/configure : xview-3.2p1.4/m4/libtool.m4 xview-3.2p1.4/configure.ac
	(cd xview-3.2p1.4 ; autoreconf -i)

xview-3.2p1.4/m4/libtool.m4 : xview-3.2p1.4/configure.ac
	(cd xview-3.2p1.4 ; libtoolize --copy)

../build/include/olgx/olgx.h : xview-3.2p1.4/lib/libolgx/olgx.h
	(cd xview-3.2p1.4/lib/libolgx ; mkdir -p ../../../../build/include/olgx)
	(cd xview-3.2p1.4/lib/libolgx ; $(MAKE) $$(realpath ../../../../build/include/olgx/olgx.h))

../build/include/pixrect : xview-3.2p1.4/lib/pixrect/Makefile
	(cd xview-3.2p1.4/lib/pixrect ; $(MAKE) install)

autoclean :
	git clean -fdx

clean :
	(cd xview-3.2p1.4; $(MAKE) clean distclean Clean)
	(cd xview-3.2p1.4; bash Build-LinuxXView.bash clean)
	rm -rf xview-3.2p1.4/build
