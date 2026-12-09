require 'set'

NB = 9

def apply(instr_idxs, startval = 0)
  return startval if instr_idxs.length.zero?

  memo_key = instr_idxs + [startval]

  preresult = (instr_idxs.length > 1) ? apply(instr_idxs.drop(1), startval) : startval

  return -1 if preresult == -1

  result =
    case instr_idxs.first
    when 0
      preresult.to_s(8).to_i
    when 1
      preresult * 5
    when 2
      (preresult / 10)
    when 3
      preresult.to_s.gsub('1', '9').to_i
    when 4
      preresult * 10 + 6
    when 5
      preresult * 7
    when 6
      preresult.to_s.gsub('0', '7').to_i
    when 7
      preresult / 3
    when 8
      preresult * 10 + 1
    else
      raise "unmatched instruction #{instr_idxs[-1].inspect}"
    end

  result > 9999 ? -1 : result
end

reverse_map = {}
10000.times do |startval|
  NB.times.map do |instr_idx|
    apply([instr_idx], startval) 
  end.select do |x|
    x >= 0 && x < 10000 && x != startval 
  end.each do |x|
    reverse_map[x] = [] unless reverse_map.key?(x)
    reverse_map[x] << startval
  end
end

ks = [0];
last_ks_length = 0
i = 0
a = nil
while ks.length > last_ks_length
  i += 1

  last_ks_length = ks.length
  ks = (ks + reverse_map.filter_map{|k,v|k if (v & ks).any? }).uniq

  if i == 3
    a = ks.inject(&:+)
  end
end

b = ks.select{|x|x>0}.inject(&:+)

puts "2026 Day 05:"
puts "  Part A: #{a}"
puts "  Part B: #{b}"
