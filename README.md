# ODY_LIDAR

## Configuration
- Check rplidar's serial-port
```sh
ls -l /dev |grep ttyUSB
```

- Give permission to the lidar
```sh
sudo chmod 666 /dev/ttyUSB0
```

## References
- [LIDAR drivers](https://github.com/slamtec/sllidar_ros2)
