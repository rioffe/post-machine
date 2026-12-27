# Post Machine Workbook

A browser game for programming the Post machine (Emil Post, 1936), set in a squared-paper school exercise book. Written as a tribute to V. A. Uspensky's little book *Машина Поста* (1979).

**Play:** https://rioffe.github.io/post-machine/

- 21 exercises, from "put one mark" to subtraction, comparison and multiplication
- Three "run it by hand" exercises: predict what a program does before you see it run
- Programs are graded in red pen: 2, 3, 4 or 5
- Every run is written out on squared paper, line by line; step back or jump to any step
- English and Russian
- A lined notes page for every exercise, and a free scratch page
- Progress, programs and notes are saved in your browser

## The machine

An endless tape of cells, each empty or marked, and a carriage over one cell. A program is a numbered list of instructions:

| Instruction | Meaning |
|---|---|
| `→ j` | move right, go to *j* |
| `← j` | move left, go to *j* |
| `V j` | mark the cell, go to *j* (breaks if already marked) |
| `ξ j` | erase the mark, go to *j* (breaks if empty) |
| `? a; b` | if the cell is empty go to *a*, otherwise go to *b* |
| `!` | stop |

## Files

- `post-machine.html` is the source of the game: one self-contained file.
- `index.html` is generated from it by `./build.sh` and is what GitHub Pages serves.
- `setting.md` is the original idea for the game.

## License
[MIT](LICENSE). The Google Fonts the page loads keep their own licence (SIL OFL).
