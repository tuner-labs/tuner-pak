# Install desktop file
desktop_file = i18n.merge_file(
    input: meson.project_name() + '.desktop.in',
    output: meson.project_name() + '.desktop',
    po_dir: join_paths(meson.project_source_root(), 'po', 'extra'),
    type: 'desktop',
    install: true,
    install_dir: join_paths(get_option('datadir'), 'applications')
)

# Install metainfo
install_data(
    meson.project_name() + '.metainfo.xml',
    install_dir: join_paths(get_option('datadir'), 'metainfo')
)

# Install GSettings schema
schemas_dir = join_paths(get_option('prefix'), get_option('datadir'), 'glib-2.0', 'schemas')
install_data(
    meson.project_name() + '.gschema.xml',
    install_dir: schemas_dir
)

# Compile schemas
meson.add_install_script(
    'glib-compile-schemas',
    schemas_dir
)

# Resources
gnome.compile_resources(
    'as-resources',
    meson.project_name() + '.gresource.xml',
    source_dir: meson.current_source_dir(),
    c_name: 'as'
)

subdir('icons')