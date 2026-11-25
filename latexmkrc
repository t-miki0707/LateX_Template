# Shared by macOS and Windows. No shell-escape or absolute paths.
$pdf_mode = 4;
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error %O %S';
$bibtex = 'bibtex %O %B';
$max_repeat = 6;
@default_files = ('main.tex');
