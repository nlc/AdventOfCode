require 'format/printf'

i =: 'roygbv' i. }: fread 'input.txt'

r =: (+/ + [:+/6*0=])@(6|}.-}:)@(0&,) NB. sum of successive differences, replacing 0 with 6
s =: ((=&0#]) , |.@(-.&0))@sort NB. reverse sort but keep 0s in front

a =: r
b =: r@s

echo '2026 Day 02:'
'  Part A: %d' printf < a i
'  Part B: %d' printf < b i

exit 0
