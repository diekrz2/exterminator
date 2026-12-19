project('exterminator',
  version: '1.0.0',
  license: 'BSD-3-Clause',
  meson_version: '>= 0.59.0')   # BL7 (jammy) ships meson 0.61

i18n = import('i18n')

prefix     = get_option('prefix')
bindir     = prefix / get_option('bindir')
datadir    = prefix / get_option('datadir')
localedir  = prefix / get_option('localedir')
pkgdatadir = datadir / meson.project_name()

# script: placeholders in src/exterminator.py.in are replaced here
conf = configuration_data()
conf.set('VERSION', meson.project_version())
conf.set('PKGDATADIR', pkgdatadir)
conf.set('LOCALEDIR', localedir)

configure_file(
  input: 'src/exterminator.py.in',
  output: 'exterminator',
  configuration: conf,
  install: true,
  install_dir: bindir,
  install_mode: 'rwxr-xr-x')

# bundled subset of elmextensions (AboutWindow, SortedList)
install_subdir('src/exterminator_ext',
  install_dir: pkgdatadir,
  exclude_directories: ['__pycache__'])

# icon (replace data/icon/exterminator.png; installed as 128x128)
install_data('data/icon/exterminator.png',
  install_dir: datadir / 'icons' / 'hicolor' / '128x128' / 'apps')

# .desktop, translated from po/
i18n.merge_file(
  input: 'data/exterminator.desktop.in',
  output: 'exterminator.desktop',
  type: 'desktop',
  po_dir: 'po',
  install: true,
  install_dir: datadir / 'applications')

subdir('po')
