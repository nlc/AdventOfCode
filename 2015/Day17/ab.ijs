require 'format/printf'

combos =: ([: (#~150=+/"1) ] #~ (#&2)@#@] #: [:i.2&^@#) > ". each cutLF fread 'input.txt'
day17a =: # combos
day17b =: ([:+/ [: (=<./) [: +/"1 *) combos

echo 'Day 17:'
'  Part A: %d' printf day17a
'  Part B: %d' printf day17b

exit 0
