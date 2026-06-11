# Builder Module

This module provisions the builder EC2 instance required by the project.

The builder instance is intended to run Docker and Docker Compose.

## Current Status

The module is implemented, but creation is controlled by:

```hcl
enable_builder = false