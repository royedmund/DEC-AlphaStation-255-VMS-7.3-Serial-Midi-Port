# Retro MIDI workstation — project direction

Decision recorded 6 December 2026: the AlphaStation 255 is the primary retro MIDI workstation development platform; the TRS-80 Model III retains gaming, real-time MIDI effects, existing file playback and existing workstation experiments. No deletion or migration of working TRS-80 software. Star Siege and its low-latency game/live transport remain supported.

## Design principles

- OpenVMS Alpha V7.3, native Digital/DEC C, conservative C89 style; use native RMS, system services and DECwindows Xlib/Motif.
- Roland SC-55 is the GM1 reference sound module; GAIA SH-01 is an initial external MIDI keyboard/controller. Keep playback and recording independent of controller brand.
- Use the dedicated AlphaStation Pico 2 native USB MIDI host as the first hardware transport. Maintain its firmware in this repository; preserve the independent TRS-80 project and hardware. Alpha high-speed variants are experimental until verified; baud must match at both ends.
- Keep musical scheduling on Pico initially. Alpha owns the user interface, composition, storage, editing and visualisation. Current 256 KiB Pico upload arena remains the per-file limit, even when Alpha has more RAM.
- Do not introduce native USB dependencies into the initial workstation. Separate transport from song model and UI so a future backend can be evaluated without rewriting the sequencer.
- No simultaneous independent clients on one Pico session. Negotiate duplex/recording capabilities and validate firmware before adding those functions.

## Roadmap

Build and test the original unmodified Jazz 2.6b and Rosegarden 2.1 kits alongside the standalone applications before working on their optional Pico integrations. The existing Jazz adapter sources are experimental and excluded from the standalone build. See [native build notes](NATIVE-BUILD.md).

Phases 0–6 are V7.3 development. Phase 7 is a separate, optional future V8.3 research project; it is not a release gate for the serial MIDI workstation.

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

### Development architecture — V7.3 now, V8.3 optional future

```mermaid
flowchart TD
    A["DEC AlphaStation 255"]
    subgraph NOW["CURRENT DEVELOPMENT — OpenVMS Alpha V7.3"]
        B["Commission hardware and compile native DEC C"]
        C["MIDIPLAY / MIDIVIS<br/>RMS, QIO, AST, DECwindows Xlib"]
        D["Future workstation on V7.3<br/>Recording, sequencing, editing, mixer and visualisation"]
        E["Proposed common MIDI transport interface"]
        B --> C --> D --> E
    end
    A --> B
    subgraph SERIAL["PRIMARY TRANSPORT — RS-232 / Pico 2"]
        F["COM2 / TTA0: verified VMS terminal device<br/>19200 baseline; up to 115200 experimental"]
        G["MAX3232 / dedicated AlphaStation Pico 2 firmware"]
        H["USB-MIDI adapter / DIN MIDI"]
        F <--> G <--> H
    end
    E <--> F
    H <--> S["Roland SC-55 / GM1<br/>GAIA SH-01 controller for future input"]
    subgraph LATER["OPTIONAL LONG-TERM RESEARCH — OpenVMS Alpha V8.3"]
        I["Back up V7.3 and verify upgrade prerequisites"]
        J["Upgrade via V7.3-2 to V8.3"]
        K["Investigate compatible PCI USB controller and host stack"]
        L["Generic USB driver / SYS$UGDRIVER<br/>Investigate user-mode QIO"]
        M["Proposed native USB MIDI backend<br/>Class 1.0 packets, queues and timestamps"]
        I --> J --> K --> L --> M
    end
    D -. "Only after V7.3 workstation is stable; optional" .-> I
    E <-. "Optional future backend after validation" .-> M
    M <-.-> N["USB MIDI controller keyboard"]
    classDef current fill:#e4edf7,stroke:#54718e,color:#18334d
    classDef serial fill:#e1f0e8,stroke:#39745a,color:#163e2d
    classDef future fill:#f7eddc,stroke:#a47b3f,color:#62461c,stroke-dasharray: 5 3
    class A,B,C,D,E current
    class F,G,H,S serial
    class I,J,K,L,M,N future
```

**Current development:** OpenVMS Alpha V7.3 and native DEC C. Begin with the existing RS-232/Pico 2 interface and validate MIDIPLAY and MIDIVIS on the actual AlphaStation. Develop the integrated workstation on V7.3 without waiting for a USB upgrade. Recording, editing and the common transport abstraction are planned, not yet implemented on VMS.

**Optional long-term goal:** after the V7.3 workstation is stable, investigate an upgrade to V8.3 and native PCI USB MIDI. Dashed links denote optional, unvalidated future work; the RS-232/Pico 2 path remains available. PCI controller compatibility and USB stack operation on the AlphaStation 255 under V8.3 remain unverified. The TRS-80 is an independent project with its own Pico 2; the AlphaStation device is never shared.

The long-term USB research target is OpenVMS Alpha V8.3, not the current V7.3 installation. HP's V8.3 new-features documentation describes a generic USB driver with a $QIO API; however, the V8.3 Alpha software product description (SPD 82.35.14) limits officially supported USB hardware to the AlphaServer ES47, ES80 and GS1280, at low/full speed. The AlphaStation 255 is listed as an OS-supported model but not as a supported USB platform. PCI card and stack operation on this workstation therefore remain experimental.

For an in-place upgrade, the V8.3 release notes specify V7.3 -> V7.3-2 -> V8.3. Before attempting this much later, verify media, licensing, firmware, patches and DECwindows compatibility; preserve a bootable V7.3 backup and test the existing serial MIDI applications after each stage. Investigate the generic USB driver (SYS$UGDRIVER) and user-mode $QIO before considering a custom kernel-mode MIDI driver.

References: [V8.3 new features](https://wiki.vmssoftware.com/OpenVMS_Version_8.3), [HP SPD 82.35.14](https://manualzilla.com/doc/7031212/hp-openvms-8.3-1h1-user-s-manual), [V8.3 release notes](https://www.digiater.nl/openvms/doc/alpha-v8.3/83final/6677/OVMS_83_REL_NOTES.PDF), [USB generic driver reference (later VSI edition)](https://docs.vmssoftware.com/vsi-openvms-io-user-s-reference-manual/).


## Related repositories

- [TRS-80 Simple MIDI OUT / MIDIPLAY](https://github.com/royedmund/TRS-80-Model-III-Simple-Midi-Out)
- [TRS-80 Workstation / canonical universal firmware development](https://github.com/royedmund/TRS-80-Model-III-Workstation-Midi)
- [Star Siege — TRS-80 GM1 gaming](https://github.com/royedmund/TRS-80-Model-III-MIDI-Invaders)

See [COMMISSIONING.md](COMMISSIONING.md) for the initial physical test session.
