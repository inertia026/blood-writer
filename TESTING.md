# How RedInk Office is tested

Every release goes through this plan. A feature counts as tested only when four things were checked:

1. **It does the right thing.** The result is compared with the expected one, not just "nothing crashed".
2. **It can be taken back.** Undo returns the exact earlier state, and redo brings the change back.
3. **It survives the file.** After saving, closing and opening again, the change is still there. Saved files are
   also opened by readers that have nothing to do with this program (python-docx, openpyxl, python-pptx, MuPDF).
4. **It looks right.** A picture of the window is taken and looked at.

## 1. Automatic tests

`blood test` runs them. They cover the document, sheet, PDF and slide engines: editing, undo, page layout,
all formulas, reading and writing every file kind, damaged files, watermarks, PDF to Word and old PowerPoint files.

## 2. Each side, feature by feature

The running program is driven by real window messages, in windows of their own.

| Side | What is gone through |
|---|---|
| Word | typing, selecting, styles, fonts, colours, lists, alignment, tables (add, delete, merge, sort), pictures, links, footnotes, headers, contents, columns, page setup, find and replace, spelling, export to PDF |
| Excel | entering, formulas, fill, sort, filter, freeze, charts, conditional colours, sheets, number formats, merge, find, CSV, export to PDF |
| PDF | reading, search, marks, drawing, text edits, pages (move, turn, delete, merge, split, crop), signatures, page numbers, watermark added and removed, save as Word, pictures or text |
| Slides | new, double, move, hide, delete, layouts, designs, text, shapes, lines, tables, pictures, grouping, turning, lining up, backgrounds, transitions, notes, overview, full-screen show with pen and pointer, PPTX, PPSX, old PPT, export to PDF, pictures or text |
| All | the four side buttons, themes, compact view, focus view, zoom, recent files, drag and drop, autosave, unsaved work warnings, settings kept beside the program |

## 3. Every shortcut

Each keyboard shortcut is pressed on its side and its effect is read back from the saved file.

## 4. Files that are hard

- Large: 300 slides, 400 PDF pages, 100,000 rows, long documents. Opening and scrolling are timed.
- Damaged: thousands of files with random bytes changed or cut short, of each kind. The program may refuse one; it may
  not crash or hang.
- Odd: empty, locked, scanned, turned pages, other alphabets, wrong file ending.

## 5. Random use

Thousands of random clicks, keys and commands on each side, with different starting points.

## 6. By hand

The released program, started from Windows Explorer, is used with the real mouse and keyboard the way a person would:
open, click, drag, type, save, close, open again.

## 7. Windows

File types set up and undone again; each kind shows its own icon colour; the program starts from a file.

## 8. The release itself

Size under 5 MB, a clean virus scan, a seal that notices changes, and the downloaded copy has the same fingerprint as the
built one.

## Not covered

Printing on paper, Windows 10, and opening the saved files in Microsoft Office itself: none of these was at hand.
