Airwolf disassembly
===================

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of [Airwolf](https://en.wikipedia.org/wiki/Airwolf_(video_game)),
created using [SkoolKit](https://skoolkit.ca).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [Airwolf disassembly](https://pobtastic.github.io/airwolf/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/airwolf/))
* [Airwolf disassembly](https://pobtastic.github.io/airwolf/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/airwolf/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/airwolf.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/airwolf.skool > airwolf.asm

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1984 [Elite Systems](https://en.wikipedia.org/wiki/Elite_Systems)
