class Instruction
  attr_accessor :name, :abs_location

  def initialize
    raise NotImplementedError
  end

  def location(*args)
    raise NotImplementedError
  end

  def type_nick
    raise NotImplementedError
  end

  def to_s
    "#{type_nick}:#{@name}"
  end
end

class AbsoluteInstruction < Instruction
  def initialize(name, abs_location)
    @name = name
    @abs_location = abs_location
  end

  def location(*args)
    @abs_location
  end

  def type_nick
    'ABS'
  end

  def to_s
    super + "=#{@abs_location.inspect}"
  end
end

class RelativeInstruction < Instruction
  attr_accessor :ref_point_name, :rel_offset
  def initialize(name, ref_point_name, rel_offset)
    @name = name
    @ref_point_name = ref_point_name
    @rel_offset = rel_offset
    @abs_location = nil
  end

  def location(*args)
    if @abs_location.nil?
      raise 'not enough args!' if args.length < 1
      dict = args.first

      ref_location = dict[@ref_point_name]&.location(*args)
      @abs_location = ref_location.zip(@rel_offset).map { |a, b| a + b }
    else
      @abs_location
    end
  end

  def type_nick
    'REL'
  end

  def to_s
    super + "(#{@ref_point_name}+#{@rel_offset.inspect})"
  end
end

class BetweenInstruction < Instruction
  attr_accessor :anchor_1_name, :anchor_2_name
  def initialize(name, anchor_1_name, anchor_2_name)
    @name = name
    @anchor_1_name = anchor_1_name
    @anchor_2_name = anchor_2_name
  end

  def location(*args)
    if @abs_location.nil?
      raise 'not enough args!' if args.length < 1
      dict = args.first

      anchor_1_location = dict[@anchor_1_name]&.location(*args)
      anchor_2_location = dict[@anchor_2_name]&.location(*args)

      @abs_location = anchor_1_location.zip(anchor_2_location).map { |a, b| (a + b) / 2 }
    else
      @abs_location
    end
  end

  def type_nick
    'BTW'
  end

  def to_s
    super + "(#{@anchor_1_name}<->#{@anchor_2_name})"
  end
end

inputlines = File.readlines('input.txt', chomp: true)
samplelines = File.readlines('sample.txt', chomp: true)

sourcelines = inputlines

instr_dict = {}
sourcelines.map do |line|
  instr =
    case line
    when /([A-Z]+) is at (-?\d+),(-?\d+)/
      AbsoluteInstruction.new($1, [$2.to_i, $3.to_i])
    when /([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)/
      RelativeInstruction.new($1, $4, [$2.to_i, $3.to_i])
    when /([A-Z]+) is between ([A-Z]+) and ([A-Z]+)/
      BetweenInstruction.new($1, $2, $3)
    else
      raise "unmatched line #{line.inspect}"
    end

  instr_dict[instr.name] = instr
end

puts instr_dict['SHOVEL'].location(instr_dict).join(',')
# puts instr_dict['X'].location(instr_dict).join(',')
instr_dict.each do |_, v|
  puts v
end

# of course--it doesn't directly specify at least some of the links in the chain leading to X.
# they will have to be solved for.
