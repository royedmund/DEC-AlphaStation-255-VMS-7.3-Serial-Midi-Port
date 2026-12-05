# in 'new' kernels (I noticed in 1.3.43) some things have changed
OLD_KERNEL=#-DOLD_KERNEL

all : mpu.o

mpu.o:	mpu.c mpu.h /usr/include/linux/version.h
	cc -m486 -O2 -Wall -DMODULE -D__KERNEL__ $(OLD_KERNEL) -DLINUX -c mpu.c 

install: mpu.o
	cp mpu.o /usr/src/linux/modules/.

clean:
	rm -f mpu.o
