# 1541 Disk Refresher

Refresher is a Commodore 64 utility for standard 35-track Commodore 1541 disks. It reads each of the 683 sectors and writes the same bytes back to the same location. Only the sector data is refreshed; the physical sector headers are left untouched. It skips unreadable sectors and reports read and write errors. It does not format disks or recover unreadable data.

**Back up important disks first.** This utility writes directly to the disk.

## Use

A precompiled version is available at [`build/refresher.prg`](build/refresher.prg). Load and run it on a C64 or in VICE with true drive emulation enabled.

The program detects drives 8 and 9 at startup. Press **F1** to start drive 8, **F3** to start drive 9, or **Q** to quit. You can start either drive while the other is running; the program alternates between them one sector at a time.

Each drive has its own progress and error display. The result stays visible after the drive finishes, and you can press its function key to run it again. A write-protected disk stops only its own refresh.

## Build

On Windows, run `build\build.cmd` with `mospeed.cmd` on your `PATH`. The script compiles [`src/refresher.bas`](src/refresher.bas) into `build\refresher.prg`.
