.PHONY:
container: staging-rootfs/usr/bin/python3.9 staging-rootfs/etc/passwd staging-rootfs/etc/group Dockerfile
	docker build -t python:3.9-chiseled .

staging-rootfs:
	mkdir $@

staging-rootfs/usr/bin/python3.9: staging-rootfs
	chisel cut --release ubuntu-20.04 --root staging-rootfs/ base-files_base base-files_release-info base-files_chisel python3.9_core

staging-rootfs/etc/passwd:
	echo "root:x:0:0:root:/root:/bin/bash" > $@

staging-rootfs/etc/group:
	echo "root:x:0:" > $@

.PHONY:
run: container
	docker run -it --rm python:3.9-chiseled

.PHONY:
clean:
	rm -rf staging-rootfs
