# Cucumber Default Content

Provides default content for the Cucumber Automated Functional
Acceptance Testing Management system. The content ships as
[Default Content](https://www.drupal.org/project/default_content)
YAML files and is imported once, when the module is installed.


## Table of contents

- Features
- Requirements
- Installation
- Usage


## Features

- A `content/` directory read by Default Content on install.
- One `menu_link_content` entity: a **Features** link in the `admin`
  menu, under `system.admin`, pointing at `internal:/features` with
  weight `1`.


## Requirements

- Drupal core (see `core_version_requirement` in
  `cucumber_default_content.info.yml`).
- [Default Content](https://www.drupal.org/project/default_content)
  `^2.0@beta` — declared both as a Composer requirement and as a
  module dependency in the info file.

The `/features` route itself comes from the Cucumber stack (the
Gherkin/Cucumber modules); this module only adds the menu link that
points at it.


## Installation

Install as you would normally install a contributed Drupal module:

```
composer require drupal/cucumber_default_content
drush en cucumber_default_content
```

Enabling the module pulls in `default_content` and imports every entity
under `content/`.


## Usage

After install, log in as an administrator and open `/admin`. The
**Features** link appears in the administration menu and opens
`/features`.

The imported entities keep the UUIDs recorded in `content/`, so they
can be edited or deleted like any other content. Re-installing the
module re-imports anything that was removed. To change what ships,
export an entity with Default Content and add the resulting YAML file
under `content/<entity_type>/<uuid>.yml`.
