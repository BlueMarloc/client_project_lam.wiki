## Chapter 2 - Container and Host

In chapter 1 we verified the internal installaton of xdebug in the docker container, in this container it is about making it available to the outside.

### ✔ Step 1. Locating the docker constructing code


* locate directory `docker_setup`
* locate file `run_container_app.sh`


* Duplicate the file to `run_container_app_xdebug.sh`
* `nano run_container_app_xdebug.sh`

and add
`--add-host=host.docker.internal:host-gateway \`

* like so:
```
docker run \
--name drupal11_devj_app_xdebug \
--add-host=host.docker.internal:host-gateway \
-v /home/bluemarloc/drupal_devj/d11/docker_volume_app:/home/docker_volume \
-t -d \
ubuntu:24.04
```

### Redefine and restart the container

*cd to where the docker construction is  .../d11*

```

cd docker_scripts
bash stop.sh

cd ../docker_setup
bash run_container_app_xdebug.sh

cd ../docker_scripts
bash start.sh

```


### ✔ Step 2 — Test Xdebug connectivity

Still inside the new container:

DNS check:
`getent hosts host.docker.internal`


Expected:

`172.17.0.1 host.docker.internal`

Port check:
`nc -zv host.docker.internal 30001`


Expected:

`Connection succeeded`

Check Xdebug log:
`tail -f /tmp/xdebug.log`


Reload Drupal page → you should now see:
`[Step Debug] Connected to debugging client`
