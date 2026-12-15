# Setting up `pdf-proofing`

Read once by whoever installs the skill. An agent using the skill does not need this file.

The skill renders PDFs with `pdftoppm` from [Poppler](https://poppler.freedesktop.org/), so the machine needs Poppler's utilities on its `PATH`:

- **Ubuntu and Debian:** `sudo apt-get install -y poppler-utils`.
- **macOS:** `brew install poppler`.
- **Windows:** `winget install --id oschwartz10612.Poppler -e`, which adds them to the user's `PATH`; a program started earlier sees them after a restart. A TeX Live install also brings them.

`pdftoppm -v` shows that it is found.
