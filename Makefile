build:
	bear -- colcon build --symlink-install

vizlidar:
	ros2 launch sllidar_ros2 view_sllidar_a1_launch.py

launchlidar:
	ros2 launch sllidar_ros2 sllidar_a1_launch.py
