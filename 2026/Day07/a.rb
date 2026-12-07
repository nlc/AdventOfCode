inputlines = File.readlines('input.txt', chomp: true)
samplelines = File.readlines('sample.txt', chomp: true)

sourcelines = samplelines

input =
  sourcelines.map do |line|
    case line
    when /([A-Z]+) is at (-?\d+),(-?\d+)/
      { name: $1, type: 'ABS', loc: [$2.to_i, $3.to_i] }
    when /([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)/
      { name: $1, type: 'REL', refpoint: $4, offset: [$2.to_i, $3.to_i] }
    when /([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/
      { name: $1, type: 'BTW', btw1: $2, btw2: $3 }
    else
      raise "unmatched line #{line.inspect}"
    end
  end
p input
