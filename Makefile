include config.mk


build:
	bear -- colcon build --symlink-install

vizlidar:
	ros2 launch sllidar_ros2 view_sllidar_a1_launch.py

launchlidar:
	ros2 launch sllidar_ros2 sllidar_a1_launch.py

echoscan:
	ros2 topic echo /scan

startmotor:
	ros2 service call /start_motor std_srvs/srv/Empty {}

stopmotor:
	ros2 service call /stop_motor std_srvs/srv/Empty {}

clean:
	rm -rf build install log

# docker
createcontainer:
	docker build -t $(docker_image) . && docker create -it \
	  --name $(docker_container) \
	  --env="DISPLAY" \
	  --env="QT_X11_NO_MITSHM=1" \
	  --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
	  --volume="$$(pwd):/ros_ws" \
	  --volume="/dev/bus/usb:/dev/bus/usb" \
	  --device="$(serial_port)" \
	  --network=host \
	  --pid=host \
	  --ipc=host \
	  --privileged \
	  $(docker_image)

startcontainer:
	xhost +local:docker && \
	docker start $(docker_container) && \
	docker exec -it $(docker_container) bash

deleteimage:
	docker stop $(docker_container) && \
	docker rm $(docker_container) && \
	docker image rm $(docker_image)
