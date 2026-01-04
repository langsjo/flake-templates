## Flake templates
Just some flake templates I'll use


Usage: `nix flake init <flakeref>#<template>`
Example: `nix flake init github:langsjo/flake-templates#default`

Can alternatively set a flake to be in your flake registry through NixOS setting `nix.registry.<name>.flake`
(or imperatively with `nix registry add`) to simply use `nix flake init <name>#<template name>`
