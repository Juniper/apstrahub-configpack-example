# Tofu Guidelines

The following OpenTofu configuration guidelines must be followed for a pack to be distributed by Apstra Hub:
- All OpenTofu configuration files are placed in the `tofu/` directory.
- All OpenTofu configuration file names must end with `.tf`.
- Only OpenTofu configuration files may be placed in the `tofu/` directory.
- All OpenTofu configuration files must be formatted with `tofu fmt`.
- A `terraform` block containing only the following must be included:
  ```terraform
  terraform {
    required_providers {
      apstra = {
        source = "Juniper/apstra" # relative path is required
        version = "0.85.2"        # version may be configured by the publisher
      }
    }
  }
  ```
- No `provider` blocks are permitted.
- No `module` blocks are permitted.
- No `provisioner` blocks are permitted.
- Tofu functions which reference the local filesystem are not permitted.

The canonical location of this file is:
https://github.com/chrismarget-j/config-pack-example/blob/main/publisher_guide/tofu-guidelines.md
