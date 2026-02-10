#!/bin/bash
sudo tee --append /etc/ld.so.conf.d/rocm.conf <<EOF
/opt/rocm/lib
/opt/rocm/lib64
EOF
sudo ldconfig

sudo update-alternatives --display rocm
sudo update-alternatives --config rocm

export LD_LIBRARY_PATH=/opt/rocm-7.2.0/lib

 pip install --upgrade pip
pip install -r /opt/rocm-7.2.0/libexec/rocprofiler-compute/requirements.txt
