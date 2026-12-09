require 'set'

# BUTTONS = File.read('input.txt').split(/ /)
# NB = BUTTONS.length
NB = 9

MEMO_APPLY = {}
def apply(instr_idxs, startval = 0)

  # puts "called apply(#{instr_idxs.inspect}, #{value.inspect})"

  return startval if instr_idxs.length.zero?

  # memo_key = instr_idxs + [value]
  memo_key = instr_idxs + [startval]

  return MEMO_APPLY[memo_key] if MEMO_APPLY.key?(memo_key)

  # preresult = (instr_idxs.length > 1) ? apply(instr_idxs.drop(1)) : (value)
  preresult = (instr_idxs.length > 1) ? apply(instr_idxs.drop(1), startval) : startval

  return MEMO_APPLY[memo_key] = -1 if preresult == -1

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

    # case instr
    # when /\[(\d)\]/
    #   return value * 10 + ($1).to_i
    # when /\[\*(\d)\]/
    #   return value * ($1).to_i
    # when /\[\/(\d)\]/
    #   return value / ($1).to_i
    # when /\[(\d)->(\d)\]/
    #   value.to_s.gsub($1, $2).to_i
    # when /\[oct\]/
    #   return value.to_s(8).to_i
    # when /\[bksp\]/
    #   return (value / 10)
    # else
    #   raise "unmatched instruction #{instr.inspect}"
    # end

  return MEMO_APPLY[memo_key] = -1 if result > 9999

  MEMO_APPLY[memo_key] = result
end

MEMO_APPLY_EXAMPLE = {}
def apply_example(instr_idxs, startval = 0)
  return startval if instr_idxs.length.zero?

  memo_key = instr_idxs + [startval]

  return MEMO_APPLY_EXAMPLE[memo_key] if MEMO_APPLY_EXAMPLE.key?(memo_key)

  preresult = (instr_idxs.length > 1) ? apply_example(instr_idxs.drop(1), startval) : startval

  return MEMO_APPLY_EXAMPLE[memo_key] = -1 if preresult == -1

  result =
    case instr_idxs.first
    when 0
      preresult * 10 + 9
    when 1
      preresult * 9
    when 2
      (preresult / 2)
    when 3
      preresult.to_s.gsub('1', '9').to_i
    when 4
      preresult.to_s(8).to_i
    when 5
      preresult / 10
    else
      raise "unmatched instruction #{instr_idxs[-1].inspect}"
    end
  return MEMO_APPLY_EXAMPLE[memo_key] = -1 if result > 9999

  MEMO_APPLY_EXAMPLE[memo_key] = result
end

# s = Set.new
# N = 7
# 
# (N + 1).times do |n|
#   puts "=== #{n} ==="
#   # puts "n=#{n}"
#   (NB ** n).times do |code|
#     value = 0
#     instr_idxs = (([0] * N) + (code.to_s(NB).chars)).last(n).map(&:to_i)
#     value = apply(instr_idxs)
# 
#     s.add(value)
#   end
# end
# 
# # File.open('memo.csv', 'w') do |f|
# #   MEMO_APPLY.sort_by{|k,_|k}.each do |k, v|
# #     f.puts "#{k.join},#{v}"
# #   end
# # end
# 
# # p s.length
# # p s
# s = s.select{|x|x>0}.sort
# p s
# p s.inject(&:+)

# seems larger than 31677421
# trying all results of applying all functi on49350748

# [oct] [*5] [bksp] [1->9] [6] [*7] [0->7] [/3] [1]

forward_map = {}
reverse_map = {}
10000.times { |startval| 9.times.map { |instr_idx| apply([instr_idx], startval) }.select { |x| x >= 0 && x < 10000 && x != startval }.each { |x| forward_map[startval] = [] unless forward_map.key?(startval); forward_map[startval] << x; reverse_map[x] = [] unless reverse_map.key?(x); reverse_map[x] << startval } }

forward_map_example = {}
reverse_map_example = {}
10000.times { |startval| 6.times.map { |instr_idx| apply_example([instr_idx], startval) }.select { |x| x >= 0 && x < 10000 && x != startval }.each { |x| forward_map_example[startval] = [] unless forward_map_example.key?(startval); forward_map_example[startval] << x; reverse_map_example[x] = [] unless reverse_map_example.key?(x); reverse_map_example[x] << startval } }

ks = [0];
last_ks_length = 0
i = 0
while ks.length > last_ks_length
  puts (i += 1)
  last_ks_length = ks.length
  ks = (ks + reverse_map.filter_map{|k,v|k if (v & ks).any? }).uniq
end

p ks
p ks.select{|x|x>0}.inject(&:+)
