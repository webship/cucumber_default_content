# Cucumber Default Content

Provides default content for the Cucumber Automated Functional
Acceptance Testing Management system. The content ships as a Drupal
recipe and is imported once, when the module is installed, by Drupal
core's default content importer. The contrib
[Default Content](https://www.drupal.org/project/default_content)
module is not needed.


## Table of contents

- Features
- Requirements
- Installation
- Usage


## Features

- A `recipes/cucumber-default-content/` recipe with a `content/`
  directory, applied from `hook_install()`.
- One `menu_link_content` entity: a **Features** link in the `admin`
  menu, under `system.admin`, pointing at `internal:/features` with
  weight `1`.


## Requirements

- Drupal core (see `core_version_requirement` in
  `cucumber_default_content.info.yml`), with its Custom Menu Links
  (`menu_link_content`) module.

The `/features` route itself comes from the Cucumber stack (the
Gherkin/Cucumber modules); this module only adds the menu link that
points at it.


## Installation

Install as you would normally install a contributed Drupal module:

```
composer require drupal/cucumber_default_content
drush en cucumber_default_content
```

Enabling the module applies the `cucumber-default-content` recipe,
which imports every entity under its `content/` directory.


## Usage

After install, log in as an administrator and open `/admin`. The
**Features** link appears in the administration menu and opens
`/features`.

The imported entities keep the UUIDs recorded in `content/`, so they
can be edited or deleted like any other content. Re-installing the
module, or applying the recipe again, re-imports anything that was
removed and skips anything that still exists, so nothing is duplicated.
That includes entities a site imported earlier with the contrib Default
Content module: they have the same UUIDs.

```
drush recipe modules/contrib/cucumber_default_content/recipes/cucumber-default-content
```

To change what ships, export an entity with core's exporter and add the
resulting YAML file under
`recipes/cucumber-default-content/content/<entity_type>/<uuid>.yml`:

```
php core/scripts/drupal content:export menu_link_content <id>
```

Sites that had the contrib module installed only for this module can
uninstall it. If Composer has already removed its code, `drush updb`
removes it from the list of installed modules.

## Sponsor

This project is free and open source. If it helps your team, please [sponsor Webship](https://webship.co/sponsor). Sponsorship keeps the Webship projects working with every new Drupal release.
