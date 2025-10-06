# Composer

Composer is PHP’s standard dependency manager, used to install, update, and manage libraries and packages required by modern applications. In the Drupal ecosystem, Composer has become the central mechanism for maintaining both Drupal core and contributed modules. It reads a project’s `composer.json` file to ensure all dependencies are version-aligned, secure, and compatible. This replaces manual downloading of modules with a reproducible and auditable workflow—critical for enterprise-grade deployments.

For DevOps engineers, Composer enables reliable automation of build and deployment processes. Using Composer within a pipeline ensures each environment (development, staging, production) is provisioned with the exact same codebase, minimizing configuration drift. Lock files guarantee consistency between builds, while commands like `composer install --no-dev` help optimize production images. Combined with caching strategies in CI tools, Composer significantly reduces build time and improves release reliability for Drupal-based infrastructures.

**Getting started**
First have a look at `composer.json` it lists required private repositories.
At the bottom you'll find a number of commands that can be executed to
manually set up the system.

**Important installation command**

*cd into `git_root`*
`composer install`

**⚠️ Warning!**

Never run `composer update` on a production environment.


### Composer custom commands

#### composer get-database:
- get-database into  `./database` directory to retrieve the initial load database-zip from repository
- which can then be imported into mariadb.

<details><summary>code</summary>

```
mkdir database,
rm -rf database/* >null,
rm -rf database/.git >null,
git clone https://github.com/Mondial-IT/database_backup.git ./database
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
