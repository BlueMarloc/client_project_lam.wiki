# Directories and structure


* `./vpscontainer`

This directory contains scripts and instructions to set up the Drupal 11 Content Management Systems
on a fresh Ubuntu 24.04 host.


#### structure
```
docker_volume_app
__ git_root
____ .vpscontainer
______ settings.local.php
______ 99-drupal-php.ini
______ 99-drupal-opcache.ini
____ database/database.mysql.gz (Temporary visible)
____ private
____ config/sync
____ composer.json
____ composer.lock
____ web
_______ sites/default/settings.local.php
_______ sites/default/settings.php
_______ sites/default/files
```

#### Details

* `docker_volume_app`: the top directory in the container
* `gitroot`: the main project directory (git repository)
* `docker_volume_app/git_root/database`: a temporary directory only present during installation, contains the database dump. Create with `composer get-database`.
* `docker_volume_app/git_root/patches`: a temporary directory, creates when running `composer get-patches`
* `docker_volume_app/git_root/scripts`: a development temporary directory, useful scripts, create when running `composer get-scripts`
* `docker_volume_app/git_root/config/sys`: Drupal writable directory for configuration files.
* `docker_volume_app/git_root/private`: Drupal writable directory for files not accessible from the web.
* `docker_volume_app/git_root/web`: Drupal's project directory.
* `docker_volume_app/git_root/web/vendor/mondial-it/patches`: all code downloaded for modules from various vendors, before being installed into web/modules.
* `docker_volume_app/git_root/web/modules`: the specific code for this installation, installed by command `composer install`
* `docker_volume_app/git_root/web/themes`: the specific theme (code) for this installation, installed by command `composer install`


### Configuration files
* `web/sites/default/settings.php`
* `./.vpscontainer/settings.local.php`
* `./.vpscontainer/99-drupal-php.ini`
* `./.vpscontainer/99-drupal-opcache.ini`
* `./composer.json`
* `./composer.lock`

