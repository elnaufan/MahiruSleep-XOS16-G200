![MahiruSleep XOS16 G200 banner](assets/mahiru-banner.png)

# MahiruSleep XOS16 G200

A screen-off CPU profile for the Infinix X6885 (Hot 60 Pro) with the Helio G200 and XOS 16. It offlines CPUs 3, 4, 5, and 7 and lowers both CPU clusters while the display is off, then restores the online cores and governors when the display wakes.

⠀⠀⠀⠀⠀⠀⠀⣠⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣿⣿⣿⣿⣿⣝⢿⣿⣿⣦⡀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⣠⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⣷⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣿⣿⣿⣿⣦⡀⠀⠀⠀⠀⠀
⠀⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣆⠀⠀⠀⠀
⠀⠀⢀⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀⠀
⠀⠀⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⠀⠀
⠀⢠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡆⠀
⠀⢸⣿⣿⣿⣿⣻⣿⣿⣿⣿⣿⡿⣿⣿⣿⣿⡟⣿⣿⣿⣿⡹⣿⣿⣿⣿⣿⣻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⠀
⠀⢸⣿⣿⣿⣿⣸⢸⣿⣿⣿⣻⣿⣿⣿⣿⡟⣧⡿⣿⣿⣯⡍⣿⣿⣿⣿⣿⢸⢹⣿⡟⣿⣿⣿⣇⡀⢘⡻⡆
⠀⢸⣿⣿⣿⣿⣿⣺⣿⣿⣿⣿⣾⠘⢙⣋⠈⢬⢡⣭⡿⣰⡇⣿⣿⣿⣿⠷⣸⢸⢛⡇⡿⢿⣿⣟⠂⠀⡏⡇
⢀⢸⣿⣿⣿⣿⢻⢻⣿⣿⣿⡗⠸⢈⠀⠨⢠⢸⡿⡘⠣⠛⠃⠃⠟⠛⠫⣄⡿⡇⢘⡇⢸⣝⣿⠿⠄⠀⠁⡇
⡼⢸⣿⡟⣿⣿⢸⣼⣿⣿⣿⠐⢰⠰⠠⠤⠼⠾⢷⢧⠂⠀⠀⡄⠀⠀⡀⣝⣵⠧⠔⢸⠀⠋⣿⢒⠁⠂⠀⠁
⠉⢸⣿⢳⣿⣿⣼⡇⣿⡟⠋⠰⢈⡀⠀⠀⢶⡄⣶⣾⣾⣶⣷⣷⣷⣴⣷⡎⠀⢀⣦⢠⡀⠀⡯⠐⠀⠀⠀⡀
⣀⣸⡃⣼⣿⣿⡇⣟⠉⠀⠀⢄⣿⡇⠀⣀⣠⡄⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⣀⣀⡀⢸⣿⠴⠂⠀⠀⠀⠀⣤
⣿⣸⢀⣿⢻⣿⢈⢸⡂⠂⠁⠀⢿⣿⣮⣟⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣿⡿⡀⠀⠀⠀⠀⡆⣜
⣿⡟⢸⡏⠸⢿⡎⠂⣾⠆⠀⡀⢈⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡗⠀⠀⠀⠀⣸⢣⣿
⣿⡇⣿⠁⠀⡈⠑⠀⢸⡉⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⠀⢰⣯⣿⣿
⣿⢻⡟⠀⢀⠉⡃⠀⠄⡅⠠⠀⠹⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃⠀⠀⠀⢀⣸⣿⣿⣿
⡟⡿⠃⠀⠰⠐⢀⢁⢑⢡⠀⠀⠀⢈⠙⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀⠀⠀⢸⣿⣿⣿⣿
⣹⠃⠀⢰⠃⡀⠠⠀⡁⢸⠀⠀⠀⢸⣷⣄⠈⠛⠿⣿⣿⣿⣿⣿⣿⡿⠟⠉⠀⠀⠀⢸⠀⠀⠀⢸⡏⣿⣿⣿
⠃⠀⢰⠏⠆⠀⠀⠀⠀⠈⠀⠀⣀⢰⣿⣿⣷⣦⣄⠀⠉⠙⠛⠋⠁⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠸⡇⠘⣿⣿
⠀⢀⡞⠀⠀⠀⠀⠀⠀⠀⠀⠀⣷⣮⣫⢿⣿⣿⣿⣿⣶⣦⣴⣦⡀⠀⠀⠀⠀⠀⠀⠋⠀⠂⠀⠀⣷⡀⠹⣿
⢀⡞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢿⣿⣿⣷⣯⢻⠿⣿⡿⣿⢿⡏⢰⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⣷⡀⢹
⡞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣏⣿⣿⣿⣾⠷⠑⠂⠩⠋⠨⣋⡁⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣷⡀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⠿⠉⠋⠉⠠⠃⠀⠐⠀⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣿⣷
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⡄⠀⠀⠀⠀⠀⠀⠀⠀⠘⠿
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣷⡀⠐⠀⠀⠀⠀⠀⠸⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⣆⠀⠀⠀⠀⠀⠀⢱⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣾⣿⣿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠇⠀⠀⠀⠀⠀⠀⠀⠀


Q: update when?

A: whenever.

## Install

Download `MahiruSleep-XOS16-G200-v1.0.1.zip` from GitHub Releases and install it through the KernelSU Manager's Modules page, then reboot. The archive is packaged with `module.prop` at its root.

This profile is tested on Infinix X6885 / Hot 60 Pro, Helio G200, Android 16 / XOS 16. CPU policy layouts differ across devices, so do not install it on a different model without checking its CPU topology.

Version 1.0.1 handles `Dozing` display states and stale service PID files, and restarts the CPU controller if it exits.

## Logging and diagnostics

The `getlog` and `catlog` helpers are included under `system/bin`.

After installation, run the logger from a root shell:

```sh
su -c 'sh /data/adb/modules/mahirusleep_xos16_g200/system/bin/getlog'
```

Leave it running while testing screen-off behaviour. In another root shell, retrieve the log with:

```sh
su -c 'sh /data/adb/modules/mahirusleep_xos16_g200/system/bin/catlog'
```

`catlog` shows screen/CPU snapshots from `/data/local/tmp/mahiru-sleep-xos16-g200/log.txt` and CPU write results from `/data/local/tmp/mahirusleep-xos16-g200.log`.

The installer also prints the original `mahiru.art` ASCII banner through `customize.sh`.


## License

MIT. See [LICENSE](LICENSE).
