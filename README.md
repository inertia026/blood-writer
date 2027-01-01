# RedInk Office

**Word documents, Excel workbooks, PDF files and presentations in one small program, a single file written from scratch in
[Blood](https://github.com/anomalyco/blood).**

Blood is a brand-new programming language, and it is amazing. RedInk Office (Blood Writer until now)
was made to push it to its limit, and Blood kept up: no libraries, no framework, no installer. Just one
small file that opens in the blink of an eye. The **Word / Excel / PDF / Slides** switch at the top left changes sides,
and a file opens on the side it belongs to. Documents are blue, sheets green, PDF files red and slides orange. One slim
row at the top holds the switch, the file's name and the tabs, so the page or sheet gets the room.

### [Download RedInk Office.exe](https://github.com/inertia026/blood-writer/raw/main/RedInk%20Office.exe)

Copy it to a USB stick, open it on a 64-bit Windows 10 or 11 PC, and start working.

![The Word side with a document open](images/writing.png)

![The Excel side with a workbook open](images/sheet.png)

![The PDF side with a file open](images/pdf.png)

![The Slides side with a presentation open](images/slides.png)

## Lightning fast

| | |
|---|---|
| Size of the whole program | **4.7 MB** (4,708,352 bytes), logo and spelling dictionary included |
| Opens in | **about 0.13 seconds** |
| Opens a 393-page Word document in | **under 0.5 seconds** |
| Memory in use after starting | **about 30 MB** |
| Files to install | **none** |

Measured on a 2019 laptop (Intel Core i7-8665U, Windows 11), from starting the program to a window
ready for typing.

## Why Blood is amazing

- **Tiny programs.** A word processor, a spreadsheet, a PDF editor and a slide maker with their own DOCX, DOC, XLSX, XLS, PPTX, PPT, RTF, CSV,
  Markdown and PDF code (reading and writing), 495 worksheet functions, charts, picture reading, font drawing, spelling
  dictionary and interface fit in 4.7 MB.
- **Real speed.** Blood compiles to native code and has no garbage collector to make it pause.
- **It can do everything itself.** ZIP packing, PNG and JPEG reading, TrueType font drawing, page
  layout, the spell checker, even the logo: all of it here is Blood code.
- **Memory safety without the ceremony.** Ownership is checked while compiling, with no lifetime
  notes to write.
- **Honest functions.** A function says what it uses, such as files or the screen, in its first line.
  Tests can swap those for stand-ins, so page layout is tested without a window or a font.
- **Tests are built in.** `blood test` runs this project's 186 tests and skips those whose result
  cannot have changed.
- **One small tool.** Checking, testing and building all come from the single `blood` command, and it
  builds this Windows program from Linux.
- **Pleasant to read.** About 65,000 lines of plain code make up the whole app.

Blood is still very young (this uses version 0.0.20, a pre-alpha), which makes what it can already do
all the more impressive.

| Upright and sideways pages together | Eight themes, two of them dark |
|---|---|
| ![A sideways page with a table](images/pages.png) | ![The Midnight theme](images/dark.png) |

## The PDF side
- **Edit the text:** click a line, type, press Enter. Add new text anywhere, in any font, size and colour
- **Pages:** see all pages small, drag them to a new place, delete, turn, double, crop, put them
  backwards, add empty ones
- **Merge:** add other PDF files, whole or only some of their pages, and also Word files, Excel files,
  text files and pictures, before, after or between the pages
- **Save only some pages:** the chosen ones as a new PDF, each page by itself, as PNG pictures, or only
  the words
- **Save as Word:** the whole PDF as a DOCX with its text, headings, lists, tables, columns, pictures and links, or
  opened at once on the Word side
- **Remove a watermark:** finds words, pictures or drawings that stand behind or over the text on the pages, shows
  what it found and takes out the one you click, or all of them
- **Mark:** highlight, underline, strike out, pen, lines, arrows, boxes, ovals
- **Put on:** pictures, stamps such as PAID or DRAFT, ticks, crosses, the date; page numbers, a watermark
  and lines at the top and foot of every page
- **Erase area:** takes the words out of the file, not only out of sight
- **Find** in the whole file, replace one or all, count and mark
- Files locked with a password open once you type it. Undo works for everything

## The Slides side
- **Files:** opens PPTX, PPTM (without its macros), PPSX, POTX and the older PPT, PPS and POT; saves PPTX and PPSX;
  exports PDF, pictures or only the words, and prints
- **Slides:** new, double, delete, hide, drag to a new place, layouts, slides from another file, all slides small
- **On a slide:** text boxes, shapes, lines, tables and pictures; drag, size and turn them, line them up, space them
  evenly, group them, bring them to the front
- **Text:** fonts, sizes, colours, bullets and numbers, alignment, links, find and replace
- **Look:** ready designs, backgrounds, slide size, page numbers, changes between slides
- **Show:** full screen from the start or this slide, with a pen and a pointer; notes for the speaker

## Telling files apart
**File > Open files with this app** tells Windows about the app. Once you choose it for a kind of file, each kind
shows the logo in a colour of its own: Word blue, Excel green, PDF red, presentations orange, text grey. Until you
choose, a kind may show an empty icon and Windows asks which program to use. The same button undoes it all. It is set up for the place where the program is now, so press it again after moving the program.

## The Excel side
- **Files:** opens XLSX, XLSM (without its macros), older XLS, CSV and TSV; saves XLSX, CSV and TSV;
  exports PDF of the whole sheet, only the selected cells or only some pages, prints the same
- **Formulas:** 495 functions, among them VLOOKUP, XLOOKUP, INDEX and MATCH, SUMIFS, COUNTIFS, FILTER,
  SORT, UNIQUE, LET, LAMBDA, dates, money, statistics and engineering. Results that spill over cells,
  names, tables and references to other sheets, hints while typing, F4 for $ signs
- **Cells:** number formats of every kind, fonts, colours, borders, merging, wrapped and turned text,
  notes, links, drag to fill with series, drag to move
- **Data:** sort, filter with tick boxes and a search (hidden rows are left alone when you delete or colour), tables with totals, splitting text, removing repeats, lists to choose from and
  other limits on what may be typed, find and replace
- **Colour rules:** by value, text, top 10, average, repeats and formulas; colour scales, bars and icons
- **Charts:** column, bar, line, area, pie, ring, scatter, bubble and radar
- **Summaries:** a summary on a new sheet (totals for each value of a column), subtotals, groups that fold,
  one sheet for each value, all sheets joined into one
- **More:** find the number that gives a result, select cells of one kind, tick boxes, headings repeated on
  every printed page, cells a formula uses and cells that use it, sheets locked except for open cells
- **Sheets:** any number, named, coloured, copied, hidden, locked; frozen rows and columns; print area,
  fit to page, headers and footers

## The Word side
- **Files:** opens and saves DOCX, RTF, TXT, CSV and Markdown (MD), opens the older Word DOC, exports PDF of the whole document, only some pages or the selected text, prints the same, saves by itself every minute
  (off until you turn it on), recent files, drop a file on the window, insert text from a file
- **Text:** fonts, sizes, bold, italic, underline, double underline, strikethrough, superscript,
  subscript, text colour, highlight, change case, clear formatting, copy formatting (the paint roller)
- **Paragraphs:** headings and other styles, alignment, line spacing, space before and after,
  first-line indent, six bullet and five number styles, indents, shading, borders, A to Z sorting,
  formatting marks
- **Insert:** pictures (PNG, JPEG, GIF, BMP), links, footnotes, page breaks, lines, symbols, date,
  time, contents list, headers, footers, page numbers, page count
- **Tables:** drag any border to resize columns and rows, even sizes, rows and columns anywhere,
  merged and split cells, cell colours
- **Longer texts:** captions that count themselves and a list of figures, bookmarks, watermark, line numbers,
  paragraphs kept together, new column, title and author
- **Letters from a list:** names from a CSV file or a table go into a letter, one letter for each
- **Compare** with an older file: new words green, words taken out red
- **Rulers:** across and down, in centimetres or inches; drag margins, indents, tab stops, table
  columns, header and footer
- **Page:** size, direction, margins, upright and sideways pages in one document, one to three columns, paper colour, page border
- **Checking:** spelling with suggestions, fixes for common slips while typing, word count
- **Lines and tables:** move, double, join, sort or turn round lines, take out empty lines, spare spaces,
  repeats and links; turn lines into a table and back, sort a table, add up its numbers, colour stripes
- **Pictures:** turn, mirror, grey, lighter, darker
- **Ready-made pages:** letter, CV, report, invoice, minutes, to-do list; tick boxes, signature line,
  dates in eight styles, sums worked out in the text
- **Look:** eight themes, background colour, zoom, focus mode, find and replace, go to page

The window opens filling the screen. Drag the file's name in the top row to move the window. Drag the
edge of the left panel to make it and its buttons smaller or bigger; the page or sheet takes the rest.
Click the open tab again to fold the panel away.

## Safety
- Nothing in a file is ever run. Macros, ActiveX controls and embedded programs are left out, and the app
  says so.
- A program, shortcut or archive that only pretends to be a document is refused, whatever its name.
- Formulas that could start programs or call the internet are taken out. Links open only web and mail
  addresses, and only when you click them. The app itself never goes online.
- Oversized, endlessly nested and damaged files are stopped by limits. Tens of thousands of deliberately
  damaged files were tried while testing.
- The program checks its own file at every start and warns if the file was damaged or changed.

This is no replacement for an antivirus program: it keeps files from doing harm *in this app*.

### Is your copy the real one?
Someone who changes the program on purpose could take the check at the start out as well. To be sure of a
copy, compare its fingerprint. Open PowerShell in the folder with the program and run:

```powershell
Get-FileHash "RedInk Office.exe"
```

The long number must be exactly this one:

```
BCCC365C52A0D5B3F796108002C912480FD00995CD14117425417B9343CDDF3A
```

It belongs to the program on this page now, and changes with every new version. If yours differs, download
the program again from this page.

## Dragging
- **Table borders:** point at a border until it lights up, then drag. Dragging the left edge moves it.
- **Rulers:** drag the ends of the white part for margins, the top arrow for the first line, the bottom
  arrows for the left and right of the text. Click the ruler to add a tab stop, click the stop to
  change its kind, drag it off to remove it. Click the corner to switch between cm and inches.
- **Header and footer:** double-click one, then drag its label or line up or down. The purple handle on
  the ruler at the side does the same. Every page follows.
- Hold Alt to move freely, without steps. Esc cancels a drag, Ctrl+Z undoes it. View > Rulers hides them.

## Keys
Ctrl+N/O/S/P, F12 save as, Ctrl+Z/Y, Ctrl+X/C/V, Ctrl+Shift+V paste words only, Ctrl+A, Ctrl+F find,
F3 next, Ctrl+B/I/U, Ctrl+Shift+U double underline, Ctrl+= subscript, Ctrl+Shift+= superscript,
Ctrl+L/E/R/J align, Ctrl+[ and ] size, Ctrl+1/2/3 headings, Ctrl+0 normal, Ctrl+Shift+L bullets,
Ctrl+M indent, Ctrl+K link, Ctrl+D date, Ctrl+Enter page break, Ctrl+Shift+C copy formatting,
Ctrl+8 formatting marks, Ctrl+Space clear formatting, Shift+F3 change case, F7 next misspelled word,
F11 focus mode, Ctrl+wheel zoom. Double-click a page's top or bottom to edit its header or footer;
Esc goes back. Ctrl+click opens a link. Ctrl+Tab goes round Word, Excel, PDF and Slides. Alt+Shift+Up or Down moves
lines, Ctrl+Shift+D doubles them, Ctrl+T adds a tick box, Ctrl+Q works out a sum. The Excel side uses the
keys known from Excel. Tab moves between table cells; after the last cell the cursor stands
outside the table, where Enter adds a row and Tab goes on below. On the PDF side Ctrl+M adds another file.
On the Slides side Ctrl+M adds a slide, Ctrl+D doubles, Ctrl+G groups, F5 starts the show and Shift+F5 starts it here.

## Limits
- Opens the older `.doc` but saves it as a new DOCX or another kind, so the original stays as it is.
  Files from before Word 97 only give their words. No files locked with a password.
- CSV files keep only the words. A CSV with more than 63 columns opens as plain text.
- Markdown keeps headings, lists, bold, links, code and tables. Pictures in it are not shown.
- CSV and Markdown files are not saved by themselves every minute, only when you save.
- Word charts are shown and saved as pictures. No comments, tracked changes, text boxes or equations. It asks before saving over a file
  that contains them.
- Page settings cannot change in the middle of a page. Parts of a file keep their own headers and
  footers, but the app cannot yet add a second one to a document.
- Size, margins, Portrait and Landscape apply to all pages of the same kind as the one you are on.
  "Turn only these pages" turns the page you are on, or the selected pages.
- No right-to-left or joined scripts such as Urdu and Arabic, and no OpenType CFF (.otf) fonts.
- Excel files: pivot tables stay as plain cells, and small charts inside cells, slicers and links to other
  workbooks are not kept. Older XLS files are saved as XLSX. Password-protected files do not open.
- PDF files: a changed line does not push the words after it to the next line. JPEG 2000 and JBIG2 pictures,
  found in some scans, are not shown (they stay in the file). Words in scanned pages are pictures and cannot
  be edited. A saved file has no password and no digital signature any more; the app asks first.
- PDF to Word: pages that are scans come across as pictures, since the app does not read words out of pictures. A
  watermark that is part of a scan cannot be taken out.
- Presentations: animations, sound and video are not played. In PPT files, drawings of the kinds EMF and WMF show as
  an empty frame. PPT files are saved as PPTX. OpenDocument (ODP) files do not open.
- Spelling is English only.
- Theme, background, recent files and added words are kept in `RedInk Office settings.txt` beside the
  program.

## Testing
[TESTING.md](TESTING.md) is the plan every release goes through.

## Running it
- Needs 64-bit Windows 10 or 11. Nothing else.
- Windows may say "Windows protected your PC", because the file is not signed by a registered
  publisher. Choose **More info**, then **Run anyway**.
- It has been run on Windows 11 only so far. Reports from Windows 10 are welcome.

## What comes from Windows
Everything on screen, all file formats, picture reading, font drawing, spelling and the open and save
windows are Blood code in this folder. Windows supplies only what a program cannot do alone: the
window with its mouse, keyboard and timers, copying the finished picture to the screen, the
clipboard, the printer, handing web links to the browser, and the font files themselves.
`package.blood` lists every Windows function used.

## Source
`doc` document and editing, `smart` typing help and contents, `layout` line and page breaking,
`rtf` `docx` `old` (DOC) `marks` (CSV and Markdown) `pdf` (writing) `build` file formats, `pack` packing, ZIP and XML, `photo` pictures, `font` fonts,
`pixel` drawing, `icons` `theme` `logo` looks, `spell` `squeeze` `dict` spelling, `win` Windows calls,
`more` the newer document commands, `guard` file safety, `ui` panels and menus, `ruler` rulers and dragging edges, `draw` pages and printing, `browse` file window, `app` commands, `main` window
and input. For the Excel side: `cells` `formula` `eval` `funcs` `fx_…` `numbers` the
engine, `xlsx_…` `xls_in` `csv` its files, `edit` `change` `tools` `things` `rules` changes and undo, `grid`
`chart` `board` `sheet_…` the screen, keys and commands. For the Slides side: the files that begin with `show`, and `pptold`
for PPT. `filetypes` tells Windows about the app. For the PDF side: `pdfin` `pdfnames` `pdffont`
`pdfscript` `pdfcolour` reading, `pdfdraw` `pdfrun` drawing, `pdfleaf` `pdfbook` changes and saving, `pdfpane`
`pdfpanel` `pdfdesk` the screen, panels and commands, `pdfwash` watermarks, `pdfword` PDF to Word. The word list comes from the English spelling file that ships with the Vim editor.

## Building it
You need Linux or WSL with [Blood](https://github.com/anomalyco/blood) 0.0.20, and the Windows import
libraries for `user32`, `gdi32`, `shell32`, `winspool` and `advapi32`. Set `BLOOD_WINLIBS` to their folder if it is
not `/opt/blood/winlibs-gui`. Then, in this folder:

    blood test
    bash release.sh

`release.sh` puts the finished `RedInk Office.exe`, with its logo inside, in `release/`. The logo is added
by `brand`, a second small program in this folder. It also seals the file for the check at the start, and
shows the fingerprint, which goes under Safety above. The release is built with short file, namespace and
function names, because every function's name is stored in the program.

## Credits
This app was made using AI, including GPT 6.3 Astra.

Made with [Blood](https://github.com/anomalyco/blood) by Anomaly. The English word list comes from the
[Vim](https://www.vim.org) editor. Their licences are in
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Licence
RedInk Office is free to use, change and share under the [MIT licence](LICENSE). The parts listed in
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) keep their own licences.
