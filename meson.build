# Copyright © 2026 tuner-labs
# SPDX-License-Identifier: GPL-3.0-or-later

##
## tuner-pak - Cross-platform radio player (Flatpak-ready)
##

project(
    'io.github.tuner_labs.tuner',
    'vala', 'c', 'rust',
    version: '2.1.0',
    meson_version: '>= 1.3.2',
)

message('Starting build for: ' + meson.project_name())

##
## Configuration
##

i18n = import('i18n')
gnome = import('gnome')
fs = import('fs')
rust = import('unstable-rust')

##
## Build Rust core library
##

message('Building Rust core library...')

tuner_core = rust.bindgen(
    input: 'vapi/tuner-core.h',
    output: 'tuner_core_rs.rs'
)

# Build tuner-core as a C-compatible library
tuner_core_lib = rust.build(
    'tuner-core',
    build_dir: meson.current_build_dir() / 'tuner-core-build'
)

##
## Translations
##

po_script = join_paths(meson.global_source_root(), 'scripts', 'merge-po.sh')
if fs.exists(po_script)
  message('Running PO merge hook...')
  run_command(po_script, check: false)
endif

subdir('po')

##
## Configuration data
##

config_data = configuration_data()
config_data.set_quoted('GETTEXT_PACKAGE', meson.project_name())
config_data.set_quoted('VERSION', meson.project_version())

debug_local = get_option('debug') and get_option('prefix') != '/app'
if debug_local
  message('DEBUG_LOCAL build')
  config_data.set_quoted('LOCALEDIR', join_paths(meson.global_build_root(), 'po'))
else
  config_data.set_quoted('LOCALEDIR', join_paths(get_option('prefix'), get_option('localedir')))
endif

config_file = configure_file(
    input: 'src/Config.vala.in',
    output: 'Config.vala',
    configuration: config_data
)

add_project_arguments(
    '-DGETTEXT_PACKAGE="@0@"'.format(meson.project_name()),
    language: 'c'
)

##
## Compile resources
##

resources = gnome.compile_resources(
    'as-resources',
    'data' / meson.project_name() + '.gresource.xml',
    source_dir: 'data',
    c_name: 'as'
)

##
## Dependencies
##

deps = [
    dependency('glib-2.0'),
    dependency('gtk+-3.0'),
    dependency('gio-2.0'),
    dependency('gee-0.8'),
    dependency('gstreamer-1.0'),
    dependency('gstreamer-player-1.0'),
    dependency('libsoup-3.0'),
    dependency('json-glib-1.0'),
]

##
## Source files
##

subdir('src')

##
## Executable
##

executable(
    meson.project_name(),
    sources,
    resources,
    config_file,
    dependencies: deps,
    link_with: tuner_core_lib,
    vala_args: ['--pkg', 'posix'],
    install: true
)

##
## Data files (desktop, icons, etc.)
##

subdir('data')

message('Build complete: ' + meson.project_name())