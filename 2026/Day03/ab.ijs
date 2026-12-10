require 'format/printf'

s =: > ('.#' i. ])each cutLF fread 'sample.txt'
i =: > ('.#' i. ])each cutLF fread 'input.txt'


gc =: {~[:{(4 2 $ 0 0 0 1 1 0 1 1)*"(1)1-~$

sq =: [: */ gc

cn=:4 : ('+/^:2(1 1 ,: (x , x)) sq ;._3 y')"0 2

p2 =: ([: (]|.~[:<._4%~$) ] {.~ (2&|)@$ + 2 2 * $)"2

r4 =: ((|:@|.)^:(i.4))"2

([: */ r4)each (1 1,:(1 1 + $ s)) <;._3 p2 s

os =: +/^:2 (1 1,:(1 1 + $ i)) ([: <. 4 %~ [: +/^:2 [: */ r4);._3 p2 i
es =: +/^:2 (1 1,:($ i)) ([: <. 4 %~ [: +/^:2 [: */ r4);._3 p2 i

a =: +/ (2 + i. {. _2 + $ i) cn i
b =: os + es

echo '2026 Day 03:'
'  Part A: %d' printf < a
'  Part B: %d' printf < b

exit 0
