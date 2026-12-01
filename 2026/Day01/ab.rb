puts '2026 Day 01:'

File.readlines('input.txt', chomp: true).map { |l| l.to_i }
  .tally.sort_by { |k,v| v }.map(&:first).tap do |x|
    puts "  Part A: #{x.last(3).inject(&:*)}"
    puts "  Part B: #{x.first(3).inject(&:*)}"
  end
