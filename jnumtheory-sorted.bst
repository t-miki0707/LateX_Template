%% Japanese numeric bibliography style for numericalbook.
%% Modified 2026-11-24 for this template; derived from unsrtnat.bst.
%% The original copyright and LPPL license notice are retained below.
%% Changes: English A-Z, then Japanese gojuon order; fullwidth colon after authors; fullwidth commas
%% between fields; literal titles; upright type; publication year last.
%% DOI/URL and notes are preserved before the year. Empty fields are skipped.
%% This modified style has a distinct name and is distributed under LPPL
%% version 1 or any later version, as permitted by the original notice.
%% Authors' literal spelling is preserved; brace Japanese personal/corporate
%% names individually in the .bib file.
%% Japanese entries: language={japanese}, yomi={hiragana author reading}.
%% A nonempty yomi also selects the Japanese group. English is the default.
%% UTF-8 yomi accepts fullwidth hiragana/katakana and prolonged vowel marks.
%% Primary: unvoiced large kana in gojuon order; secondary: voicing;
%% tertiary: large/small kana. Dates and titles break remaining ties.
%% Unknown dates follow known dates. Citation order does not affect sorting.
%% Requires ordinary BibTeX 0.99d (byte-oriented UTF-8); no extra executable.
%% File: `jnumtheory-sorted.bst'
%% A modification of `unsrt.bst' for use with natbib package 
%%
%% Copyright 1993-2007 Patrick W Daly
%% Max-Planck-Institut f\"ur Sonnensystemforschung
%% Max-Planck-Str. 2
%% D-37191 Katlenburg-Lindau
%% Germany
%% E-mail: daly@mps.mpg.de
%%
%% This program can be redistributed and/or modified under the terms
%% of the LaTeX Project Public License Distributed from CTAN
%% archives in directory macros/latex/base/lppl.txt; either
%% version 1 of the License, or any later version.
%%
 % Version and source file information:
 % \ProvidesFile{natbst.mbs}[2007/11/26 1.93 (PWD)]
 %
 % BibTeX `plainnat' family
 %   version 0.99b for BibTeX versions 0.99a or later,
 %   for LaTeX versions 2.09 and 2e.
 %
 % For use with the `natbib.sty' package; emulates the corresponding
 %   member of the `plain' family, but with author-year citations.
 %
 % With version 6.0 of `natbib.sty', it may also be used for numerical
 %   citations, while retaining the commands \citeauthor, \citefullauthor,
 %   and \citeyear to print the corresponding information.
 %
 % For version 7.0 of `natbib.sty', the KEY field replaces missing
 %   authors/editors, and the date is left blank in \bibitem.
 %
 % Includes field EID for the sequence/citation number of electronic journals
 %  which is used instead of page numbers.
 %
 % Includes fields ISBN and ISSN.
 %
 % Includes field URL for Internet addresses.
 %
 % Includes field DOI for Digital Object Idenfifiers.
 %
 % Works best with the url.sty package of Donald Arseneau.
 %
 % Works with identical authors and year are further sorted by
 %    title text, as in the standard plain.bst etc.
 %
ENTRY
  { address
    author
    booktitle
    chapter
    doi
    eid
    edition
    editor
    howpublished
    institution
    isbn
    issn
    journal
    key
    language
    month
    note
    number
    organization
    pages
    publisher
    school
    series
    title
    type
    url
    volume
    year
    yomi
  }
  {}
  { label extra.label sort.label short.list }

INTEGERS { output.state before.all mid.sentence after.sentence after.block after.author }

FUNCTION {init.state.consts}
{ #0 'before.all :=
  #1 'mid.sentence :=
  #2 'after.sentence :=
  #3 'after.block :=
  #4 'after.author :=
}

STRINGS { s t }

FUNCTION {output.nonnull}
{ 's :=
  output.state before.all =
    'write$
    { output.state after.author =
        { "：" * write$ }
        { "，" * write$ }
      if$
    }
  if$
  mid.sentence 'output.state :=
  s
}

FUNCTION {output}
{ duplicate$ empty$
    'pop$
    'output.nonnull
  if$
}

FUNCTION {output.check}
{ 't :=
  duplicate$ empty$
    { pop$ "empty " t * " in " * cite$ * warning$ }
    'output.nonnull
  if$
}

FUNCTION {fin.entry}
{ write$ newline$ }

FUNCTION {new.block}
{ output.state before.all =
    'skip$
    { after.block 'output.state := }
  if$
}

FUNCTION {new.sentence}
{ output.state after.block =
    'skip$
    { output.state before.all =
        'skip$
        { after.sentence 'output.state := }
      if$
    }
  if$
}

FUNCTION {not}
{   { #0 }
    { #1 }
  if$
}

FUNCTION {and}
{   'skip$
    { pop$ #0 }
  if$
}

FUNCTION {or}
{   { pop$ #1 }
    'skip$
  if$
}

FUNCTION {new.block.checka}
{ empty$
    'skip$
    'new.block
  if$
}

FUNCTION {new.block.checkb}
{ empty$
  swap$ empty$
  and
    'skip$
    'new.block
  if$
}

FUNCTION {new.sentence.checka}
{ empty$
    'skip$
    'new.sentence
  if$
}

FUNCTION {new.sentence.checkb}
{ empty$
  swap$ empty$
  and
    'skip$
    'new.sentence
  if$
}

FUNCTION {field.or.null}
{ duplicate$ empty$
    { pop$ "" }
    'skip$
  if$
}

FUNCTION {emphasize}
{ duplicate$ empty$
    { pop$ "" }
    { "\emph{" swap$ * "}" * }
  if$
}

INTEGERS { nameptr namesleft numnames }

FUNCTION {format.names}
{ 's :=
  #1 'nameptr :=
  s num.names$ 'numnames :=
  numnames 'namesleft :=
    { namesleft #0 > }
    { s nameptr "{ff~}{vv~}{ll}{, jj}" format.name$ 't :=
      nameptr #1 >
        { "，" *
          t "others" =
            { "ほか" * }
            { t * }
          if$
        }
        't
      if$
      nameptr #1 + 'nameptr :=
      namesleft #1 - 'namesleft :=
    }
  while$
}

FUNCTION {format.key}
{ empty$
    { key field.or.null }
    { "" }
  if$
}

FUNCTION {format.authors}
{ author empty$
    { "" }
    { author format.names }
  if$
}

FUNCTION {format.editors}
{ editor empty$
    { "" }
    { editor format.names "（編）" * }
  if$
}

FUNCTION {format.isbn}
{ isbn empty$
    { "" }
    { new.block "ISBN " isbn * }
  if$
}

FUNCTION {format.issn}
{ issn empty$
    { "" }
    { new.block "ISSN " issn * }
  if$
}

FUNCTION {format.url}
{ url empty$
    { "" }
    { "\url{" url * "}" * }
  if$
}

FUNCTION {format.doi}
{ doi empty$
    { "" }
    { "\url{https://doi.org/" doi * "}" * }
  if$
}

FUNCTION {format.title}
{ title field.or.null }

FUNCTION {format.full.names}
{'s :=
  #1 'nameptr :=
  s num.names$ 'numnames :=
  numnames 'namesleft :=
    { namesleft #0 > }
    { s nameptr
      "{vv~}{ll}" format.name$ 't :=
      nameptr #1 >
        {
          namesleft #1 >
            { ", " * t * }
            {
              numnames #2 >
                { "," * }
                'skip$
              if$
              t "others" =
                { " et~al." * }
                { " and " * t * }
              if$
            }
          if$
        }
        't
      if$
      nameptr #1 + 'nameptr :=
      namesleft #1 - 'namesleft :=
    }
  while$
}

FUNCTION {author.editor.full}
{ author empty$
    { editor empty$
        { "" }
        { editor format.full.names }
      if$
    }
    { author format.full.names }
  if$
}

FUNCTION {author.full}
{ author empty$
    { "" }
    { author format.full.names }
  if$
}

FUNCTION {editor.full}
{ editor empty$
    { "" }
    { editor format.full.names }
  if$
}

FUNCTION {make.full.names}
{ type$ "book" =
  type$ "inbook" =
  or
    'author.editor.full
    { type$ "proceedings" =
        'editor.full
        'author.full
      if$
    }
  if$
}

FUNCTION {output.bibitem}
{ newline$
  "\bibitem[" write$
  label write$
  ")" make.full.names duplicate$ short.list =
     { pop$ }
     { * }
   if$
  "]{" * write$
  cite$ write$
  "}" write$
  newline$
  ""
  before.all 'output.state :=
}

FUNCTION {n.dashify}
{ 't :=
  ""
    { t empty$ not }
    { t #1 #1 substring$ "-" =
        { t #1 #2 substring$ "--" = not
            { "--" *
              t #2 global.max$ substring$ 't :=
            }
            {   { t #1 #1 substring$ "-" = }
                { "-" *
                  t #2 global.max$ substring$ 't :=
                }
              while$
            }
          if$
        }
        { t #1 #1 substring$ *
          t #2 global.max$ substring$ 't :=
        }
      if$
    }
  while$
}

FUNCTION {format.date}
{ year duplicate$ empty$
    { "empty year in " cite$ * warning$
       pop$ "" }
    'skip$
  if$
  month empty$
    'skip$
    { month
      " " * swap$ *
    }
  if$
  extra.label *
}

FUNCTION {format.btitle}
{ title emphasize
}

FUNCTION {tie.or.space.connect}
{ duplicate$ text.length$ #3 <
    { "~" }
    { " " }
  if$
  swap$ * *
}

FUNCTION {either.or.check}
{ empty$
    'pop$
    { "can't use both " swap$ * " fields in " * cite$ * warning$ }
  if$
}

FUNCTION {format.bvolume}
{ volume empty$
    { "" }
    { "volume" volume tie.or.space.connect
      series empty$
        'skip$
        { " of " * series emphasize * }
      if$
      "volume and number" number either.or.check
    }
  if$
}

FUNCTION {format.number.series}
{ volume empty$
    { number empty$
        { series field.or.null }
        { output.state mid.sentence =
            { "number" }
            { "Number" }
          if$
          number tie.or.space.connect
          series empty$
            { "there's a number but no series in " cite$ * warning$ }
            { " in " * series * }
          if$
        }
      if$
    }
    { "" }
  if$
}

FUNCTION {format.edition}
{ edition empty$
    { "" }
    { "第" edition * "版" * }
  if$
}

INTEGERS { multiresult }

FUNCTION {multi.page.check}
{ 't :=
  #0 'multiresult :=
    { multiresult not
      t empty$ not
      and
    }
    { t #1 #1 substring$
      duplicate$ "-" =
      swap$ duplicate$ "," =
      swap$ "+" =
      or or
        { #1 'multiresult := }
        { t #2 global.max$ substring$ 't := }
      if$
    }
  while$
  multiresult
}

FUNCTION {format.pages}
{ pages empty$
    { "" }
    { pages multi.page.check
        { "pp.~" pages n.dashify * }
        { "p.~" pages * }
      if$
    }
  if$
}

FUNCTION {format.eid}
{ eid empty$
    { "" }
    { "art." eid tie.or.space.connect }
  if$
}

FUNCTION {format.vol.num.pages}
{ volume field.or.null
  number empty$
    'skip$
    { "\penalty0 (" number * ")" * *
      volume empty$
        { "there's a number but no volume in " cite$ * warning$ }
        'skip$
      if$
    }
  if$
  pages empty$
    'skip$
    { duplicate$ empty$
        { pop$ format.pages }
        { ":\penalty0 " * pages n.dashify * }
      if$
    }
  if$
}

FUNCTION {format.vol.num.eid}
{ volume field.or.null
  number empty$
    'skip$
    { "\penalty0 (" number * ")" * *
      volume empty$
        { "there's a number but no volume in " cite$ * warning$ }
        'skip$
      if$
    }
  if$
  eid empty$
    'skip$
    { duplicate$ empty$
        { pop$ format.eid }
        { ":\penalty0 " * eid * }
      if$
    }
  if$
}

FUNCTION {format.chapter.pages}
{ chapter empty$
    'format.pages
    { type empty$
        { "chapter" }
        { type "l" change.case$ }
      if$
      chapter tie.or.space.connect
      pages empty$
        'skip$
        { ", " * format.pages * }
      if$
    }
  if$
}

FUNCTION {format.in.ed.booktitle}
{ booktitle empty$
    { "" }
    { editor empty$
        { "In " booktitle emphasize * }
        { "In " format.editors * ", " * booktitle emphasize * }
      if$
    }
  if$
}

FUNCTION {empty.misc.check}
{ author empty$ title empty$ howpublished empty$
  month empty$ year empty$ note empty$
  and and and and and
  key empty$ not and
    { "all relevant fields are empty in " cite$ * warning$ }
    'skip$
  if$
}

FUNCTION {format.thesis.type}
{ type empty$
    'skip$
    { pop$
      type "t" change.case$
    }
  if$
}

FUNCTION {format.tr.number}
{ type empty$
    { "Technical Report" }
    'type
  if$
  number empty$
    { "t" change.case$ }
    { number tie.or.space.connect }
  if$
}

FUNCTION {format.article.crossref}
{ key empty$
    { journal empty$
        { "need key or journal for " cite$ * " to crossref " * crossref *
          warning$
          ""
        }
        { "In \emph{" journal * "}" * }
      if$
    }
    { "In " }
  if$
  " \citet{" * crossref * "}" *
}

FUNCTION {format.book.crossref}
{ volume empty$
    { "empty volume in " cite$ * "'s crossref of " * crossref * warning$
      "In "
    }
    { "Volume" volume tie.or.space.connect
      " of " *
    }
  if$
  editor empty$
  editor field.or.null author field.or.null =
  or
    { key empty$
        { series empty$
            { "need editor, key, or series for " cite$ * " to crossref " *
              crossref * warning$
              "" *
            }
            { "\emph{" * series * "}" * }
          if$
        }
        'skip$
      if$
    }
    'skip$
  if$
  " \citet{" * crossref * "}" *
}

FUNCTION {format.incoll.inproc.crossref}
{ editor empty$
  editor field.or.null author field.or.null =
  or
    { key empty$
        { booktitle empty$
            { "need editor, key, or booktitle for " cite$ * " to crossref " *
              crossref * warning$
              ""
            }
            { "In \emph{" booktitle * "}" * }
          if$
        }
        { "In " }
      if$
    }
    { "In " }
  if$
  " \citet{" * crossref * "}" *
}


FUNCTION {jnum.end.authors}
{ output.state before.all =
    'skip$
    { after.author 'output.state := }
  if$
}

FUNCTION {jnum.authors}
{ format.authors output
  jnum.end.authors
}

FUNCTION {jnum.authors.editors}
{ author empty$
    { format.editors output }
    { format.authors output }
  if$
  jnum.end.authors
}

FUNCTION {jnum.authors.organization}
{ author empty$
    { organization output }
    { format.authors output }
  if$
  jnum.end.authors
}

FUNCTION {jnum.editors.organization}
{ editor empty$
    { organization output }
    { format.editors output }
  if$
  jnum.end.authors
}

FUNCTION {jnum.volume}
{ volume empty$ { "" } { "Vol.~" volume * } if$ }

FUNCTION {jnum.number}
{ number empty$ { "" } { "No.~" number * } if$ }

FUNCTION {jnum.pages}
{ pages empty$
    { eid empty$ { "" } { "Article~" eid * } if$ }
    { format.pages }
  if$
}

FUNCTION {jnum.extras}
{ format.doi output
  format.url output
  note output
}

FUNCTION {jnum.year}
{ year empty$ { "n.d." } { year } if$ output }

FUNCTION {jnum.chapter}
{ chapter empty$ { "" } { "第" chapter * "章" * } if$ }

FUNCTION {article}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  journal "journal" output.check
  jnum.volume output
  jnum.number output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {book}
{ output.bibitem
  jnum.authors.editors
  format.title "title" output.check
  format.edition output
  publisher "publisher" output.check
  address output
  jnum.volume output
  series output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {booklet}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  howpublished output
  address output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {inbook}
{ output.bibitem
  jnum.authors.editors
  format.title "title" output.check
  format.edition output
  publisher output
  address output
  jnum.volume output
  jnum.chapter output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {incollection}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  booktitle "booktitle" output.check
  format.editors output
  format.edition output
  publisher output
  address output
  jnum.volume output
  series output
  jnum.chapter output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {inproceedings}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  booktitle "booktitle" output.check
  jnum.volume output
  jnum.number output
  organization output
  publisher output
  address output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {conference} { inproceedings }

FUNCTION {manual}
{ output.bibitem
  jnum.authors.organization
  format.title "title" output.check
  format.edition output
  author empty$ 'skip$ { organization output } if$
  address output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {mastersthesis}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  school "school" output.check
  type empty$ { "修士論文" } { type } if$ output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {misc}
{ output.bibitem
  jnum.authors.organization
  format.title output
  howpublished output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {phdthesis}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  school "school" output.check
  type empty$ { "博士論文" } { type } if$ output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {proceedings}
{ output.bibitem
  jnum.editors.organization
  format.title "title" output.check
  jnum.volume output
  series output
  jnum.number output
  editor empty$ 'skip$ { organization output } if$
  publisher output
  address output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {techreport}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  institution "institution" output.check
  type output
  jnum.number output
  address output
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {unpublished}
{ output.bibitem
  jnum.authors
  format.title "title" output.check
  jnum.pages output
  jnum.extras
  jnum.year
  fin.entry
}

FUNCTION {default.type} { misc }


MACRO {jan} {"January"}

MACRO {feb} {"February"}

MACRO {mar} {"March"}

MACRO {apr} {"April"}

MACRO {may} {"May"}

MACRO {jun} {"June"}

MACRO {jul} {"July"}

MACRO {aug} {"August"}

MACRO {sep} {"September"}

MACRO {oct} {"October"}

MACRO {nov} {"November"}

MACRO {dec} {"December"}



MACRO {acmcs} {"ACM Computing Surveys"}

MACRO {acta} {"Acta Informatica"}

MACRO {cacm} {"Communications of the ACM"}

MACRO {ibmjrd} {"IBM Journal of Research and Development"}

MACRO {ibmsj} {"IBM Systems Journal"}

MACRO {ieeese} {"IEEE Transactions on Software Engineering"}

MACRO {ieeetc} {"IEEE Transactions on Computers"}

MACRO {ieeetcad}
 {"IEEE Transactions on Computer-Aided Design of Integrated Circuits"}

MACRO {ipl} {"Information Processing Letters"}

MACRO {jacm} {"Journal of the ACM"}

MACRO {jcss} {"Journal of Computer and System Sciences"}

MACRO {scp} {"Science of Computer Programming"}

MACRO {sicomp} {"SIAM Journal on Computing"}

MACRO {tocs} {"ACM Transactions on Computer Systems"}

MACRO {tods} {"ACM Transactions on Database Systems"}

MACRO {tog} {"ACM Transactions on Graphics"}

MACRO {toms} {"ACM Transactions on Mathematical Software"}

MACRO {toois} {"ACM Transactions on Office Information Systems"}

MACRO {toplas} {"ACM Transactions on Programming Languages and Systems"}

MACRO {tcs} {"Theoretical Computer Science"}


READ

FUNCTION {sortify}
{ purify$
  "l" change.case$
}

INTEGERS { len }

FUNCTION {chop.word}
{ 's :=
  'len :=
  s #1 len substring$ =
    { s len #1 + global.max$ substring$ }
    's
  if$
}

FUNCTION {format.lab.names}
{ 's :=
  s #1 "{vv~}{ll}" format.name$
  s num.names$ duplicate$
  #2 >
    { pop$ " et~al." * }
    { #2 <
        'skip$
        { s #2 "{ff }{vv }{ll}{ jj}" format.name$ "others" =
            { " et~al." * }
            { " and " * s #2 "{vv~}{ll}" format.name$ * }
          if$
        }
      if$
    }
  if$
}

FUNCTION {author.key.label}
{ author empty$
    { key empty$
        { cite$ #1 #3 substring$ }
        'key
      if$
    }
    { author format.lab.names }
  if$
}

FUNCTION {author.editor.key.label}
{ author empty$
    { editor empty$
        { key empty$
            { cite$ #1 #3 substring$ }
            'key
          if$
        }
        { editor format.lab.names }
      if$
    }
    { author format.lab.names }
  if$
}

FUNCTION {author.key.organization.label}
{ author empty$
    { key empty$
        { organization empty$
            { cite$ #1 #3 substring$ }
            { "The " #4 organization chop.word #3 text.prefix$ }
          if$
        }
        'key
      if$
    }
    { author format.lab.names }
  if$
}

FUNCTION {editor.key.organization.label}
{ editor empty$
    { key empty$
        { organization empty$
            { cite$ #1 #3 substring$ }
            { "The " #4 organization chop.word #3 text.prefix$ }
          if$
        }
        'key
      if$
    }
    { editor format.lab.names }
  if$
}

FUNCTION {calc.short.authors}
{ type$ "book" =
  type$ "inbook" =
  or
    'author.editor.key.label
    { type$ "proceedings" =
        'editor.key.organization.label
        { type$ "manual" =
            'author.key.organization.label
            'author.key.label
          if$
        }
      if$
    }
  if$
  'short.list :=
}

FUNCTION {calc.label}
{ calc.short.authors
  short.list
  "("
  *
  year duplicate$ empty$
  short.list key field.or.null = or
     { pop$ "" }
     'skip$
  if$
  *
  'label :=
}


STRINGS { jnum.kana.table jnum.rest jnum.char jnum.scan jnum.row
          jnum.primary jnum.voice.key jnum.small.key jnum.weight
          jnum.voice jnum.small jnum.vowel jnum.prev.weight jnum.prev.vowel }
INTEGERS { jnum.found jnum.invalid jnum.consume }

FUNCTION {jnum.init.table}
{ "ぁ010101あ010001ぃ020102い020002ぅ030103う030003ぇ040104え040004"
  "ぉ050105お050005か060001が061001き070002ぎ071002く080003ぐ081003" *
  "け090004げ091004こ100005ご101005さ110001ざ111001し120002じ121002" *
  "す130003ず131003せ140004ぜ141004そ150005ぞ151005た160001だ161001" *
  "ち170002ぢ171002っ180103つ180003づ181003て190004で191004と200005" *
  "ど201005な210001に220002ぬ230003ね240004の250005は260001ば261001" *
  "ぱ262001ひ270002び271002ぴ272002ふ280003ぶ281003ぷ282003へ290004" *
  "べ291004ぺ292004ほ300005ぼ301005ぽ302005ま310001み320002む330003" *
  "め340004も350005ゃ360101や360001ゅ370103ゆ370003ょ380105よ380005" *
  "ら390001り400002る410003れ420004ろ430005ゎ440101わ440001ゐ450002" *
  "ゑ460004を470005ん480048ゔ031003ゕ060101ゖ090104ァ010101ア010001" *
  "ィ020102イ020002ゥ030103ウ030003ェ040104エ040004ォ050105オ050005" *
  "カ060001ガ061001キ070002ギ071002ク080003グ081003ケ090004ゲ091004" *
  "コ100005ゴ101005サ110001ザ111001シ120002ジ121002ス130003ズ131003" *
  "セ140004ゼ141004ソ150005ゾ151005タ160001ダ161001チ170002ヂ171002" *
  "ッ180103ツ180003ヅ181003テ190004デ191004ト200005ド201005ナ210001" *
  "ニ220002ヌ230003ネ240004ノ250005ハ260001バ261001パ262001ヒ270002" *
  "ビ271002ピ272002フ280003ブ281003プ282003ヘ290004ベ291004ペ292004" *
  "ホ300005ボ301005ポ302005マ310001ミ320002ム330003メ340004モ350005" *
  "ャ360101ヤ360001ュ370103ユ370003ョ380105ヨ380005ラ390001リ400002" *
  "ル410003レ420004ロ430005ヮ440101ワ440001ヰ450002ヱ460004ヲ470005" *
  "ン480048ヴ031003ヵ060101ヶ090104ヷ441001ヸ451002ヹ461004ヺ471005" *
  'jnum.kana.table :=
}
EXECUTE {jnum.init.table}

FUNCTION {jnum.is.japanese}
{ yomi empty$ not
  language field.or.null "l" change.case$ "japanese" = or
  language field.or.null "l" change.case$ "ja" = or
}

FUNCTION {jnum.kana.append}
{ jnum.primary jnum.weight * 'jnum.primary :=
  jnum.voice.key jnum.voice * 'jnum.voice.key :=
  jnum.small.key jnum.small * 'jnum.small.key :=
  jnum.weight 'jnum.prev.weight :=
  jnum.vowel 'jnum.prev.vowel :=
}

FUNCTION {jnum.kana.lookup}
{ #0 'jnum.found :=
  jnum.kana.table 'jnum.scan :=
  { jnum.scan empty$ not jnum.found not and }
  { jnum.scan #1 #9 substring$ 'jnum.row :=
    jnum.row #1 #3 substring$ jnum.char =
      { #1 'jnum.found :=
        jnum.row #4 #2 substring$ 'jnum.weight :=
        jnum.row #6 #1 substring$ 'jnum.voice :=
        jnum.row #7 #1 substring$ 'jnum.small :=
        jnum.row #8 #2 substring$ 'jnum.vowel :=
        jnum.kana.append
      }
      { jnum.scan #10 global.max$ substring$ 'jnum.scan := }
    if$
  }
  while$
}

FUNCTION {jnum.kana.sort}
{ 'jnum.rest :=
  "" 'jnum.primary :=
  "" 'jnum.voice.key :=
  "" 'jnum.small.key :=
  "" 'jnum.prev.weight :=
  "" 'jnum.prev.vowel :=
  #0 'jnum.invalid :=
  { jnum.rest empty$ not }
  { #3 'jnum.consume :=
    jnum.rest #1 #3 substring$ 'jnum.char :=
    jnum.rest #1 #1 substring$ " " =
      { #1 'jnum.consume := }
      { jnum.char "　" = jnum.char "・" = or
          'skip$
          { jnum.char "ー" =
              { jnum.prev.vowel empty$
                  { #1 'jnum.invalid := }
                  { jnum.prev.vowel 'jnum.weight :=
                    jnum.prev.vowel 'jnum.vowel :=
                    "0" 'jnum.voice :=
                    "0" 'jnum.small :=
                    jnum.kana.append
                  }
                if$
              }
              { jnum.kana.lookup
                jnum.found not
                  { #1 'jnum.invalid :=
                    jnum.primary "99" * 'jnum.primary :=
                  }
                  'skip$
                if$
              }
            if$
          }
        if$
      }
    if$
    jnum.rest jnum.consume #1 + global.max$ substring$ 'jnum.rest :=
  }
  while$
  jnum.invalid
    { "invalid yomi in " cite$ *
      ": use fullwidth hiragana/katakana (precomposed voiced kana)" * warning$ }
    'skip$
  if$
  jnum.primary
  "    " * jnum.voice.key *
  "    " * jnum.small.key *
}

FUNCTION {jnum.sort.names}
{ 's :=
  #1 'nameptr :=
  s num.names$ 'numnames :=
  ""
  { nameptr numnames > not }
  { nameptr #1 > { "   " * } 'skip$ if$
    s nameptr "{vv{ } }{ll{ }}{  ff{ }}{  jj{ }}" format.name$
    sortify *
    nameptr #1 + 'nameptr :=
  }
  while$
}

FUNCTION {jnum.author.sort}
{ author empty$
    { editor empty$
        { organization empty$
            { key empty$
                { title field.or.null sortify }
                { key sortify }
              if$
            }
            { organization sortify }
          if$
        }
        { editor jnum.sort.names }
      if$
    }
    { author jnum.sort.names }
  if$
}

FUNCTION {jnum.year.sort}
{ year empty$
    { "9999" }
    { year "l" change.case$ "n.d." =
        { "9999" }
        { year sortify }
      if$
    }
  if$
}

FUNCTION {jnum.entry.sort}
{ jnum.is.japanese
    { "1    "
      yomi empty$
        { "missing yomi for Japanese entry " cite$ * warning$
          "99    " jnum.author.sort *
        }
        { yomi jnum.kana.sort }
      if$
      *
    }
    { "0    " jnum.author.sort * }
  if$
  "    " * jnum.year.sort *
  "    " * title field.or.null sortify *
  "    " * cite$ *
  #1 entry.max$ substring$
}

INTEGERS { seq.num }

FUNCTION {init.seq}
{ #0 'seq.num :=}

EXECUTE {init.seq}

FUNCTION {int.to.fix}
{ "000000000" swap$ int.to.str$ *
  #-1 #10 substring$
}


FUNCTION {presort}
{ calc.label
  jnum.entry.sort 'sort.label :=
  label sortify "    " * sort.label *
  #1 entry.max$ substring$ 'sort.key$ :=
}

ITERATE {presort}

SORT

STRINGS { longest.label last.label next.extra }

INTEGERS { longest.label.width last.extra.num number.label }

FUNCTION {initialize.longest.label}
{ "" 'longest.label :=
  #0 int.to.chr$ 'last.label :=
  "" 'next.extra :=
  #0 'longest.label.width :=
  #0 'last.extra.num :=
  #0 'number.label :=
}

FUNCTION {forward.pass}
{ last.label label =
    { last.extra.num #1 + 'last.extra.num :=
      last.extra.num int.to.chr$ 'extra.label :=
    }
    { "a" chr.to.int$ 'last.extra.num :=
      "" 'extra.label :=
      label 'last.label :=
    }
  if$
  number.label #1 + 'number.label :=
}

FUNCTION {reverse.pass}
{ next.extra "b" =
    { "a" 'extra.label := }
    'skip$
  if$
  extra.label 'next.extra :=
  extra.label
  duplicate$ empty$
    'skip$
    { "{\natexlab{" swap$ * "}}" * }
  if$
  'extra.label :=
  label extra.label * 'label :=
}

EXECUTE {initialize.longest.label}

ITERATE {forward.pass}

REVERSE {reverse.pass}

FUNCTION {bib.sort.order}
{ sort.label  'sort.key$ :=
}

ITERATE {bib.sort.order}

SORT

FUNCTION {begin.bib}
{   preamble$ empty$
    'skip$
    { preamble$ write$ newline$ }
  if$
  "\begin{thebibliography}{" number.label int.to.str$ * "}" *
  write$ newline$
  "\providecommand{\natexlab}[1]{#1}"
  write$ newline$
  "\providecommand{\url}[1]{\texttt{#1}}"
  write$ newline$
  "\expandafter\ifx\csname urlstyle\endcsname\relax"
  write$ newline$
  "  \providecommand{\doi}[1]{doi: #1}\else"
  write$ newline$
  "  \providecommand{\doi}{doi: \begingroup \urlstyle{rm}\Url}\fi"
  write$ newline$
}

EXECUTE {begin.bib}

EXECUTE {init.state.consts}

ITERATE {call.type$}

FUNCTION {end.bib}
{ newline$
  "\end{thebibliography}" write$ newline$
}

EXECUTE {end.bib}
