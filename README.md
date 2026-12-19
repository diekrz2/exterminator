# Exterminator 
Exterminator is a system process killer written in Python and Elementary. Recently made compatible with Bodhi Linux 7, Debian Trixie and Ubuntu Noble.

Radiance Theme:

<img width="717" height="435" alt="shot-2026-12-19_21-10-27" src="https://github.com/user-attachments/assets/30653773-519c-4fd6-899a-18e84ca442d1" />


Default Theme:

<img width="658" height="430" alt="exterminator-default" src="https://github.com/user-attachments/assets/f93632e6-3444-4d7e-afc2-c6b8e6c220d6" />

## Changelog 0.2.4 -> 1.0.0
- The app works on Bodhi Linux and distros like Debian Trixie and Ubuntu Noble. Also in 32-bit.
- Options to display per-core Cpu usage and swap memory
- Settings.json. The app now remembers user choices (path: ~/.config/exterminator/settings.json)
- The scrollbar that allows you to scroll through processes works again
- Localization, and Italian translation
- meson build

### Requires:
- python3
- python-efl
- elmextensions
- python3-psutil

>[!IMPORTANT]
>This app requires some elmextensions bindings to function. The ones included in the project with the relevant license were taken from: https://github.com/BodhiDev/python3-elm-extensions The content of "sortedlist.py" has been altered to make the scrollbar work correctly. For the original file, always refer to the link to the BodhiDev repo.

## Installation:
```
meson setup build
ninja -C build
sudo ninja -C build install
```

### Credits: 
- [Jeff Hoogland](http://www.jeffhoogland.com/)

*Bug fixes, usage options for cpu and memory, localization and build:*

-  **diekrz2**

