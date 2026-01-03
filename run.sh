docker run -it --rm \
	--runtime nvidia \
	--network host \
	-e DISPLAY=$DISPLAY \
	-v /tmp/.X11-unix:/tmp/.X11-unix \
	-v /data/jetson_containers/data:/data \
	-v /mnt/data/horsey:/mnt/data/horsey \
	orin-nano-tf:jp6.1 /bin/bash
