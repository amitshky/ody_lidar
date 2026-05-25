# ody_lidar

## Configuration
- Check rplidar's serial-port
```sh
ls -l /dev |grep ttyUSB
```

- Give permission to the lidar
```sh
sudo chmod 666 /dev/ttyUSB0
```
- or, add your user to `dialout` group
```sh
sudo usermod -aG dialout $USER
```

## References
- [LIDAR drivers](https://github.com/slamtec/sllidar_ros2)
