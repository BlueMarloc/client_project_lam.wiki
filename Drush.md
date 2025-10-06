# Drush

Drush (short for *Drupal Shell*) is a command-line interface that enables developers and DevOps engineers to interact directly with Drupal installations. It streamlines repetitive administrative tasks such as clearing caches, running database updates, managing users, and executing configuration imports. By automating these operations, Drush reduces human error and accelerates deployment workflows, making it a core tool for maintaining consistent environments across development, staging, and production.

For DevOps teams, Drush integrates seamlessly into CI/CD pipelines and automation scripts. It can be used in container builds, GitHub Actions, or Ansible playbooks to perform post-deploy actions like database migrations and cache rebuilds without manual intervention. Because Drush commands can operate remotely over SSH, it is also effective for centralized site management across multiple environments or clusters. In short, Drush bridges the gap between application management and infrastructure automation for Drupal systems.

**Drush location**

* Run drush as `vendor/bin/drush`
* Type `vendor/bin/drush` to display a list of commands.

<details><summary>Example drush commands</summary>

#### Install/Uninstall modules

Examples

`vendor/bin/drush pm:uninstall mit_mute_afiv_requirement -y`
`vendor/bin/drush pm:uninstall mute_afiv_requirement -y`

The project browser on dev only, has production issues.
`vendor/bin/drush pm:uninstall project_browser -y`


#### Cache rebuild
This is practically needed after every drush action taken.
