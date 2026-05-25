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
