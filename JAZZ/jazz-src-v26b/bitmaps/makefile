
all: panic.xpm

# if one is there, all should be there
panic.xpm : panic.bmp
	for i in *.bmp; do n=`basename $$i .bmp`; echo $$i; bmptoppm $$i | ppmtoxpm -name tb_$$n > $$n.xpm; done

reverse:
	for i in *.xpm; do n=`basename $$i .xpm`; echo $$i; xpmtoppm < $$i | ppmtobmp > $$n.bmp ; done

ppm2bmp:
	for i in *.ppm; do n=`basename $$i .ppm`; echo $$i; ppmtobmp < $$i > $$n.bmp; done

clean:
	rm -f *.xpm 
