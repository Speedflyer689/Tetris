# Tetris
A command-line version of Tetris written in C.

This version requires a terminal or command window with ANSI support.

## Build

Run `make` to build `tetris.out`. The build uses `cc` by default; set `CC` to
choose another compiler, for example `make CC=clang`. Run `make clean` to remove
the executable.

## Code style

C source and header files use the repository's `.clang-format` rules. Run
`make format` to format them and `make format-check` to check formatting. These
checks run in GitHub Actions along with builds using GCC and Clang.
