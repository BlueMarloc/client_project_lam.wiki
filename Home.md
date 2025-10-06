
# BlueMarloc - Life After Me - CMS
## Drupal 11 - Content Management System

Regards repository version 11.2.3.18 okt 2025

# Installation

<details><summary>Scripts and execution</summary>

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

</details>

# Composer
First see composer.json it lists all required private repositories.
and at the bottom you'll find a number of commands that can be executed to manually set up the system.

<details><summary>The commands</summary>

#### composer get-database:
- get-database into  `./database` directory to retrieve the initial load database-zip from repository
- which can the be imported into mariadb.
<details><summary>code</summary>

```
"mkdir database",
"rm -rf database/* >null",
"rm -rf database/.git >null",
"git clone https://github.com/Mondial-IT/database_backup.git ./database"
```

</details>

#### get-files:
- get-files get drupal images files from repository, copy into web.. and remove .\\files directory.
<details><summary>code</summary>

```
"mkdir -p ./files",
"rm -rf ./files/*",
"git clone https://github.com/Mondial-IT/gh_d11_lam_files.git ./files",
"cp -vr ./files/* web/sites/default/files",
"sudo chmod -R 775 web/sites/default/files",
"sudo chown -R www-data:www-data web/sites/default/files",
"rm -rf ./files",
"echo \"Files copied to web/sites/default/files and files directory removed\""
```
</details>

#### get-scripts

- get-scripts get deploy and management scripts from repository
- clones into ./scripts directory
- removes any existing scripts directory first.

<details><summary>code</summary>
```
"echo \"get-scripts get deploy and management scripts from repository\"",
"mkdir -p ./scripts",
"rm -rf ./scripts/*",
"git clone https://github.com/Mondial-IT/scripts.git ./scripts"
],
```
</details>

#### get-patches:
- get-patches retrieves the patches repository, to add or update patches.
- this repository is loaded into vendor/mondial-it/patches by composer install or update.
- and then applied to the web directory by post-install-cmd and post-update-cmd commands.


- **To create a patch**:
  - copy the file to be patched with the fill path from web into patches/web .. unpatched
  - Make the changes in the web code and copy the changed file into patches/web ..
  - Where it will be applied onto web modules and themes by composer post-install-cmd and post-update-cmd
  - git push the patches repository to github for later use. Delete the patches folder after pushing.

<details><summary>code</summary>
```
git clone https://github.com/Mondial-IT/patches.git ./patches
```
</details>

#### composer apply-repairs:
* init-repairs.sh is run (automatically), to fix known issues, after the initial `composer install` or `update`
* This script runs a number of drush commands to disable modules, and fix drupal settings.
* See the comments in the script for more information.
<details><summary>code</summary>
```
sh .devcontainer/init_repairs.sh
```
</details>

#### composer display-versions:
* Displaying versions of key components: PHP, MariaDB, Apache, Drupal, and xdebug.
* This is useful for verifying that the correct versions are installed and for troubleshooting.

**Versions (5/okt)**
* php 8.3
* mariadb 10.11
* apache 2.4
* drupal 11.2.3
* composer 2.6.4
* xdebug 3.4.0
* git 2.41.0

<details><summary>code</summary>
```
sh .vpscontainer/display_versions.sh
```
</details>

#### composer apply-patches
* applies patches to web directory modules and themes
* This script copies patches from the vendor/mondial-it/patches directory to the web directory.
* This is useful for manually applying patches after composer install or update.
* It assumes composer install has already required the patches repository into vendor/mondial-it/patches

<details><summary>code</summary>
```
cp -vr vendor/mondial-it/patches/web/* web
```
</details>

#### composer install-mariadb:
* Installing MariaDB and importing database
* This script installs MariaDB and imports the database from the database directory.
* See the comments in the script for more information.
* Make sure to run get-database first to retrieve the database backup.
* Then run this script to install MariaDB and import the database.
* You can also specify a different database backup file by setting the MARIADB_BACKUP_PATH environment variable.
* For example:
* MARIADB_BACKUP_PATH=database/_database/my_backup.mysql bash .vpscontainer/init_mariadb_importdb.sh
<details><summary>code</summary>
```
bash .vpscontainer/init_mariadb.sh
```
</details>


#### composer install-apache:
* Installing Apache and configuration
* This script installs Apache and configures it for Drupal.
* See the comments in the script for more information.
* Make sure to run this script after installing PHP and before starting the web server.
<details><summary>code</summary>
```
bash .vpscontainer/init_apache.sh
```
</details>

#### composer install-drupal:
* Installing Drupal and setting permissions
* This script installs Drupal and sets the correct permissions on the files directory.
* See the comments in the script for more information.
* Make sure to run this script after installing Apache and before accessing the site.

<details><summary>code</summary>
```
bash .vpscontainer/init_drupal.sh
```
</details>

#### composer install-xdebug:
* Installing xdebug for debugging
* This script installs xdebug and verifies the installation.
* See the comments in the script for more information.
* Make sure to run this script in a development environment only.

* note this needs some additional work to get it working as advertised.
* @See xdebug documentation.
<details><summary>code</summary>
```
"echo \"Installing xdebug\"",
"bash .vpscontainer/init_xdebug_verify.sh",
"bash .vpscontainer/init_xdebug.sh"
```
</details>

#### composer install-authorisations (github authorisations):
* Installing GitHub authorisations for private repositories
* This script sets up SSH keys and configures Git to access private repositories on GitHub.
* See the comments in the script for more information.
* Make sure to run this script before running composer install or update if you have private repositories in your composer.json.
<details><summary>code</summary>
```
"bash .vpscontainer/init_authorisations.sh"
```
</details>

#### post-install-cmd and post-update-cmd
These commands are run automatically by composer after install or update.
They apply the patches from vendor/mondial-it/patches to the web directories.

<details><summary>code</summary>
```
cp -vr vendor/mondial-it/patches/web/* web
```
</details>

#### composer post-update-cmd
* These commands are run automatically by composer after update.
* They apply patches to the web directory from the vendor/mondial-it/patches repository.
<details><summary>code</summary>
```
cp -vr vendor/mondial-it/patches/web/* web
```
</details>

</details>

# Drush

<details><summary>the drush commands</summary>

#### Install/Uninstall modules

Examples

`vendor/bin/drush pm:uninstall mit_mute_afiv_requirement -y`
`vendor/bin/drush pm:uninstall mute_afiv_requirement -y`

The project browser on dev only, has production issues.
`vendor/bin/drush pm:uninstall project_browser -y`


#### Cache rebuild
This is practically needed after every drush action taken.

</details>

# Directories and structure

<details><summary>Details</summary>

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


</details>

# GitHub

<details><summary>GitHub authorization</summary>

## adding authorization to the site.

#### private key
nano ~/.ssh/github
paste private key (received from BlueMarloc)

## permissions
sudo chmod 600 ~/.ssh/github

## create ~/.ssh/config

```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/github
  IdentitiesOnly yes" >~/.ssh/config
```
</details>


# Support

Visit https://github.com/Mondial-IT
and create an issue.
