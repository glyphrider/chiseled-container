# Using chisel

```
sudo snap install chisel
sudo make staging-rootfs
```

# Using docker

```
sudo snap install docker
sudo make container
sudo make run
```

# Building a FIPS compliant container

_(and why we use `root`)_

In the below example, you can enable fips-updates _or_ fips; it is your choice

```
sudo pro attach <your token goes here>
sudo pro enable fips

sudo make clean staging-rootfs
```

Watch the output and confirm that FIPS versions of SSL are being used to build the rootfs

You can then build the container and run the result

```
sudo make run
```
