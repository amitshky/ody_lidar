FROM osrf/ros:jazzy-desktop-full

RUN apt-get update && apt-get install -y \
    bear \
    git \
    make \
    neovim \
    python3-colcon-common-extensions \
    python3-pip \
    python3-rosdep \
    ros-jazzy-joint-state-publisher-gui \
    ros-jazzy-rmw-cyclonedds-cpp \
    ros-jazzy-ros2-control \
    ros-jazzy-ros2-controllers \
    ros-jazzy-rqt \
    ros-jazzy-twist-mux \
    ros-jazzy-webots-ros2 \
    ros-jazzy-webots-ros2-driver \
    ros-jazzy-xacro \
    wget \
    && rm -rf /var/lib/apt/lists/*

# RUN wget https://github.com/cyberbotics/webots/releases/download/R2023b/webots-R2023b-x86-64.tar.bz2 && \
#     tar -xjf webots-R2023b-x86-64.tar.bz2 -C /opt && \
#     ln -s /opt/webots/webots /usr/local/bin/webots && \
#     rm webots-R2023b-x86-64.tar.bz2

RUN rosdep update

# Create and set workspace
RUN mkdir -p /ros_ws/
WORKDIR /ros_ws

ENV QT_X11_NO_MITSHM=1
ENV XDG_RUNTIME_DIR=/tmp/runtime-root
ENV SHELL=/bin/bash

# Auto-source ROS 2 + aliases
RUN echo "alias sr='source /opt/ros/jazzy/setup.bash'" >> ~/.bashrc && \
    echo "alias sl='source install/setup.bash'" >> ~/.bashrc && \
    echo "alias build='colcon build --symlink-install'" >> ~/.bashrc && \
    echo "alias launch='ros2 launch op3_webots robot_manager.launch.py'" >> ~/.bashrc && \
    echo "export WEBOTS_HOME=/opt/webots" >> ~/.bashrc && \
    echo "export LD_LIBRARY_PATH=\$WEBOTS_HOME/lib/controller:\$LD_LIBRARY_PATH" >> ~/.bashrc

CMD ["/bin/bash"]
