# Making with Claude

Things I build or fix with Claude, and the working material that goes with each one: measurements, drawings to scale, parts to print, and parts to buy. What I set out to learn lives in [learning-with-claude](https://github.com/Atcold/learning-with-claude) instead.

Each folder is one project.

- [Garden](garden/): stepping stones on gravel between three raised beds, the drip pipe, where the rain goes, and measuring the ground's height with two poles and a board.
- [Sealed pour adapter](soda-pour-adapter/): pouring sparkling water from an upside-down bottle that stays closed, with the section drawing, the parts to print, the parts to buy, and a 3D animation of the assembly.
- [Reading light](reading-light/): a light under the cabinet above a bed, with the bed wall drawn to scale from its measurements and three light positions checked against two reading poses.

## Measurement pages

A measurement page is one HTML file that opens in the browser. It draws the object to scale and puts each measurement as a field on the drawing; typing a value redraws it. In the reading light's page, grey fields are estimates and blue fields are measured, and the browser keeps what you type.

## Building

The write-ups are LaTeX. Run `./install.sh` once per Mac first: it fetches and runs alfdoc's own installer, which installs the shared style at `~/Library/texmf/tex/latex/alfdoc/`. From the root, `make build garden` runs `latexmk` in that folder, and the PDF lands in its `build/`, named after the folder (`garden/build/garden.pdf`). A project also answers to its short key in `.keys` (`make sp`). `make list` names the projects with their keys, and `make help` the commands. Shared colours, boxes, and rules come from [alfdoc](https://github.com/Atcold/alfdoc), which `alfdoc.pl` finds or fetches.
