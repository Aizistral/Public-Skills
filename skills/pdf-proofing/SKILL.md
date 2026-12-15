---
name: pdf-proofing
description: Proofing a PDF you created or changed - render the delivered file and look at every page. Use before reporting any PDF you generated or edited as done.
---

# PDF proofing

A PDF is **proofed** when the file at its delivery path, as last written, has been rendered to images and you have looked at every page of that render. Report a PDF as done only once it is proofed.

1. Render the delivered file itself with Poppler, one image per page: `pdftoppm -r 100 -png <file> <prefix>`. The proof is of this file: the HTML it was printed from, a browser screenshot, a preview of an earlier build and extracted text each show something else.
2. Look at each page image, at a size where body text is readable. A contact sheet of thumbnails checks page order only. On each page check the glyphs (non-Latin text such as Cyrillic drawn as letters, never boxes), clipped or overlapping text, table columns and cell wrapping, where pages break, margins, and that headers, footers and page numbers are present.
3. Fix what you find, in the generator and never in the render.
4. Any write to the file after the proof makes it unproofed, however small the change: start again from step 1, for every page the change can move.

In the final message, say that the delivered file was proofed, and name any defect left in it.
