require 'format/printf'

i =: > ".each cutLF fread 'input.txt'
'a b' =: ([: */"(1) _3 3 ({."0 1) ~.{~[:/:#/.~) i

echo '2026 Day 01:'
'  Part A: %d' printf < a
'  Part B: %d' printf < b

exit 0
