# Retro MIDI workstation — project direction

Decision recorded 6 December 2026: the AlphaStation 255 is the primary retro MIDI workstation development platform; the TRS-80 Model III retains gaming, real-time MIDI effects, existing file playback and existing workstation experiments. No deletion or migration of working TRS-80 software. Star Siege and its low-latency game/live transport remain supported.

## Design principles

- OpenVMS Alpha V7.3, native Digital/DEC C, conservative C89 style; use native RMS, system services and DECwindows Xlib/Motif.
- Roland SC-55 is the GM1 reference sound module; GAIA SH-01 is an initial external MIDI keyboard/controller. Keep playback and recording independent of controller brand.
- Keep the existing Pico 2 native USB MIDI host as the first hardware transport. Preserve the shared protocol, known-working firmware and 19200 TRS-80 builds. Alpha high-speed variants are experimental until verified; baud must match at both ends.
- Keep musical scheduling on Pico initially. Alpha owns the user interface, composition, storage, editing and visualisation. Current 256 KiB Pico upload arena remains the per-file limit, even when Alpha has more RAM.
- Do not introduce native USB dependencies into the initial workstation. Separate transport from song model and UI so a future backend can be evaluated without rewriting the sequencer.
- No simultaneous independent clients on one Pico session. Negotiate duplex/recording capabilities and validate firmware before adding those functions.

## Roadmap

| Phase | Work | Status / exit gate |
|---|---|---|
| 0 | Retrieve and commission AlphaStation | Hardware health, backups, V7.3 and DEC C confirmed |
| 1 | Native MIDIPLAY, existing Pico interface | Native compilation, binary SMF upload, SC-55 audio, clean cancel and completion at 19200 |
| 2 | High-speed serial | Measure 38400, 57600 and 115200; no dropped bytes or UART faults; retain stable fallback |
| 3 | MIDIVIS DECwindows graphics | Native Xlib build, pitch bars and radial vectors, verify smooth rendering and no playback regression |
| 4 | MIDI input and recording | Use existing Pico bidirectional capabilities after negotiation; GAIA input, timestamps, note-off safety, SMF save/reload |
| 5 | Integrated MIDI workstation | Transport controls, song library, multitrack event model, tempo map, piano roll, channel mixer, GM1 program/bank selection, quantise, undo and SMF import/export |
| 6 | Additional graphics | Particle system, vector waves, projected wireframes and note-event display; measure CPU/render performance |
| 7 | Native PCI USB research | Deferred V8.3 upgrade and PCI USB feasibility investigation; see below |

The integrated workstation is a future application, not a claim that recording or editing already exists on OpenVMS. First bring up the actual machine and preserve reliable playback.

## Future PCI USB and native MIDI driver (deferred)

Investigate the AlphaStation's PCI slot voltage/keying, supported host-controller chipset and firmware/OS requirements before purchasing a card. A PCI USB controller alone is insufficient: the future V8.3 Alpha installation must have a compatible USB host-controller driver and stack (or these would need to be implemented). Do not assume USB support on other Alpha models establishes compatibility with this workstation.

If feasible, investigate USB MIDI 1.0 class enumeration, endpoint descriptors, bulk transfers, USB MIDI event packets, disconnect/cancellation, timestamping, queueing, and an OpenVMS user-mode interface. Prefer an existing compatible stack and user-mode approach before kernel driver development. A native VMS device/class driver is a much later research project, not a prerequisite for the workstation. The existing Pico/RS-232 path remains the dependable fallback. USB MIDI keyboards may also be connected through the Pico only where firmware and USB topology support it; do not assume hub or multi-device support.

### Proposed long-term native PCI USB MIDI architecture

```mermaid
flowchart TD
    K["USB MIDI controller keyboard<br/>USB MIDI Class 1.0"]
    P["PCI USB host controller<br/>Compatible chipset to be investigated"]
    subgraph V["OpenVMS Alpha V8.3 — DEC AlphaStation 255 (future upgrade)"]
        U["USB host driver and stack<br/>Generic USB driver / QIO to investigate"]
        M["Native MIDI device interface<br/>USB MIDI packets · Event queues · Timestamps"]
        W["DECwindows MIDI Workstation"]
        U <--> M
        M <--> W
    end
    K <--> P
    P <--> U
    classDef hardware fill:#e8eef5,stroke:#54718e,color:#18334d
    classDef software fill:#e1f0e8,stroke:#39745a,color:#163e2d
    class K,P hardware
    class U,M,W software
```

*Proposed long-term architecture. PCI controller compatibility and USB stack operation on the AlphaStation 255 under OpenVMS V8.3 remain unverified.*

This is deferred research, not a dependency of the initial MIDI workstation. The existing Pico 2 / RS-232 transport on V7.3 remains the initial implementation and fallback.

The long-term USB research target is OpenVMS Alpha V8.3, not the current V7.3 installation. HP's V8.3 new-features documentation describes a generic USB driver with a $QIO API; however, the V8.3 Alpha software product description (SPD 82.35.14) limits officially supported USB hardware to the AlphaServer ES47, ES80 and GS1280, at low/full speed. The AlphaStation 255 is listed as an OS-supported model but not as a supported USB platform. PCI card and stack operation on this workstation therefore remain experimental.

For an in-place upgrade, the V8.3 release notes specify V7.3 -> V7.3-2 -> V8.3. Before attempting this much later, verify media, licensing, firmware, patches and DECwindows compatibility; preserve a bootable V7.3 backup and test the existing serial MIDI applications after each stage. Investigate the generic USB driver (SYS$UGDRIVER) and user-mode $QIO before considering a custom kernel-mode MIDI driver.

References: [V8.3 new features](https://wiki.vmssoftware.com/OpenVMS_Version_8.3), [HP SPD 82.35.14](https://manualzilla.com/doc/7031212/hp-openvms-8.3-1h1-user-s-manual), [V8.3 release notes](https://www.digiater.nl/openvms/doc/alpha-v8.3/83final/6677/OVMS_83_REL_NOTES.PDF), [USB generic driver reference (later VSI edition)](https://docs.vmssoftware.com/vsi-openvms-io-user-s-reference-manual/).


## Related repositories

- [TRS-80 Simple MIDI OUT / MIDIPLAY](https://github.com/royedmund/TRS-80-Model-III-Simple-Midi-Out)
- [TRS-80 Workstation / canonical universal firmware development](https://github.com/royedmund/TRS-80-Model-III-Workstation-Midi)
- [Star Siege — TRS-80 GM1 gaming](https://github.com/royedmund/TRS-80-Model-III-MIDI-Invaders)

See [COMMISSIONING.md](COMMISSIONING.md) for the initial physical test session.
