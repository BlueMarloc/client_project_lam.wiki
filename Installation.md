
# BlueMarloc - Life After Me - CMS
## Drupal 11 - Content Management System

Regards repository version 11.2.3.18 okt 2025


* init.sh

This script is the combination of scripts mentioned below, it installs everything for the installation. It bootstraps the container, installing required packages and provisioning Drupal.

**Important!**

*Set up `./vpscontainer/settings.local.php` to the desired credentials then
run from  `docker_volume_app/git_root` as `bash .vpscontainer/init.sh --run`*


### Executes

#### php and composer
  * init_php_and_composer.sh

Copies the opcache and php ini file to the correct location for apache, apt get php modules and get composer latest, enable apache modules

#### The Database
* init_mariadb.sh

*Uses credentials from `./vpscontainer/settings.local.php`*

* Starts MariaDB
* Creates the database and user with the credentials from `settings.local.php`
* Imports the database from `./database/...mysql`, (cloned from the repository).

*Manual command: `composer get-database`* Retrieves the database dump file
*Manual command: `composer install-mariadb`* Installs it

#### The Webserver
* init_apache.sh

Creates the apache vhost`.conf` in `./vpscontainer`, to be manually copied to `/etc/apache2/site-available`

*Manual command: `composer install-apache`*

#### Access to GitHub
* init_authorisations.sh

Initialize gitHub authorizations required for `composer update` to be able to run

#### The CMS
*Note settings.local.php is the main settings file for a drupal installation with the database credentials, directory setup and domain information.*

* init_drupal.sh

Actions:
* Copies `./vpscontainer/settings.local.php` it to `/sites/default/files`.
* Runs `composer install` which uses `composer.lock` to retrieve and place all code and theme files.
* Applies patches
* Applies repairs
* Applies file and directory permissions

*Manual command: `composer install-drupal`*
*Manual command: `composer apply-repairs`*
*Manual command: `composer apply-patches`*

#### a Report
* init_display_versions.sh

Displays what is currently configured.
*Manual command: `composer display-versions`*


