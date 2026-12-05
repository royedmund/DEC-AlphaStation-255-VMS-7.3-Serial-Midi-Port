# JAZZ 2.6b — original OpenVMS distribution

Original port by Patrick Moreau, 18 August 1997; original authors Andreas Voss and Per Sigmond. This directory is reserved for the **unmodified** historical source and distribution files, independently of the experimental [JAZZ-PICO](../JAZZ-PICO) adapter.

The supplied outer archive JAZZ_V26B.zip contains jazz-v26b.zip and a freeware README. Inner archive SHA-256: `1af238f69af3f8d58795f11f1418e2980c5fab6db74f01b73c90c16ac09a9c8e` (4,380,160 bytes; 241 ZIP entries including 233 files). The import workflow accepts only an archive matching this checksum. The original ZIP is the authoritative VMS installation kit, including RMS file attributes; extracted files are for browsing and source review.

## Original build on Alpha / V7.3

Transfer jazz-v26b.zip in binary mode and extract using a VMS-aware Info-ZIP UNZIP. Keep the original kit separate from all modifications. Install wxWindows 1.67 for OpenVMS/Motif and DEC C++; set the required WX logical names for your installation. From the extracted Jazz root:

```text
$ SET DEFAULT [.SRC]
$ @COMPILE_AXP
$ @LINK_AXP
```

See the original port notes and scripts for prerequisites and configuration. The supplied Alpha and VAX executables are historical; native V7.3 testing remains outstanding. Original Jazz does not have functional hardware MIDI playback under VMS; first test editing/SMF export and use standalone MIDIPLAY or MIDIVIS for exported files. Do not apply experimental Pico changes until the original build is validated.

Licence: original distribution includes COPYING (GNU GPL). Preserve all copyright and licence notices. See [historical research](../HISTORICAL-MIDI.md).

Archive mirror: https://www.digiater.nl/openvms/decus/decwindows/jazz-v26b.zip
