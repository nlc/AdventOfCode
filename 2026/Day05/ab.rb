require 'set'

MEMO_APPLY = {}
def apply(instr, value)
  memo_key = [instr, value]
  return MEMO_APPLY[key] if MEMO_APPLY.key?(memo_key)

  case instr
  when /\[(\d)\]/
    return value * 10 + ($1).to_i
  when /\[\*(\d)\]/
    return value * ($1).to_i
  when /\[\/(\d)\]/
    return value / ($1).to_i
  when /\[(\d)->(\d)\]/
    value.to_s.gsub($1, $2).to_i
  when /\[oct\]/
    return value.to_s(8).to_i
  when /\[bksp\]/
    return (value / 10)
  else
    raise "unmatched instruction #{instr.inspect}"
  end
end

buttons = File.read('input.txt').split(/ /)
# buttons = %w[[9] [*9] [/2] [1->9] [oct] [bksp]]
b = buttons.length

s = Set.new
N = 6

(N + 1).times do |n|
  # puts "n=#{n}"
  (b ** n).times do |code|
    value = 0
    (([0] * N) + (code.to_s(b).chars)).last(n).map(&:to_i).each do |instr_idx|
      # print instr_idx
      value = apply(buttons[instr_idx], value)
    end
    # puts
    s.add(value)
  end
end

p s.length
p s
# p s.select{|x|x < 10000}.inject(&:+)
p s.select{|x|x < 10000}.inject(&:+)
