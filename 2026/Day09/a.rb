require 'byebug'

REAL_STATES = %w[# | - F 7 L J] # all legal states--'.' is unknown
CONNECTIONS = %i[right above left below]
STATE2CONNECTION = {
  '#' => [],
  '|' => %i[above below],
  '-' => %i[right left],
  'F' => %i[right below],
  '7' => %i[left below],
  'L' => %i[right above],
  'J' => %i[above left],
  '.' => %i[right above left below]
}
CONNECTION2STATE = {}
STATE2CONNECTION.each do |state, connections|
  connections.each do |connection|
    CONNECTION2STATE[connection] = [] unless CONNECTION2STATE.key?(connection)
    CONNECTION2STATE[connection] << state if REAL_STATES.include?(state)
  end
end
CONNECTIONPAIR2TRACE = STATE2CONNECTION.invert
CONNECTIONPAIR2TRACE.delete_if { |k, v| k.length != 2 }
# p CONNECTIONPAIR2TRACE

CONNECTIONSET2POSSSTATES = {}
(CONNECTIONS.length + 1).times do |subsetsize|
  CONNECTIONS.combination(subsetsize) do |subset|
    poss_states =
      subset.combination(2).map do |pair| # all pairs
        CONNECTIONPAIR2TRACE[pair]
      end

    CONNECTIONSET2POSSSTATES[subset.sort] = poss_states
  end
end

CONNECTION2VEC = {
  right: [1, 0],
  above: [0, -1],
  left: [-1, 0],
  below: [0, 1],
}

OPPOSITECONNECTION = {
  right: :left,
  above: :below,
  left: :right,
  below: :above
}



si = File.readlines('sample_input.txt', chomp: true).map(&:chars)
so = File.readlines('sample_output.txt', chomp: true).map(&:chars)

i = File.readlines('input.txt', chomp: true).map(&:chars)

poss =
  i.map do |row|
    row.map do |ch|
      STATE2CONNECTION[ch]
    end
  end

def posscons_to_states(arr)
  arr.map do |row|
    row.map do |conns|
      possible_states = CONNECTIONSET2POSSSTATES[conns.sort]

      case possible_states.length
      when 0
        '#'
      when 1
        possible_states.first
      else
        '.'
      end
    end
  end
end

BASETIMES = {
  '.' => 0,
  '#' => 0,
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13
}

def calc_print_time(state_arr)
  state_arr.map.with_index do |row, y|
    row.map.with_index do |state, x|
      position_factor = 1 + y + 1000 * x
      BASETIMES[state] * position_factor
    end.sum
  end.sum
end

def pp_arr(arr)
  puts posscons_to_states(arr).map(&:join).join("\n")
end

def plus(a, b)
  a.zip(b).map { |ea, eb| ea + eb }
end

def get(arr, coord) # x, y
  x, y = coord
  return [] if x < 0 || y < 0

  arr[y]&.[](x) || []
end

def nbr_coord(coord, conn)
  plus(coord, CONNECTION2VEC[conn])
end

def determine_once(poss)
  poss.map.with_index do |row, y|
    row.map.with_index do |my_poss_conns, x|
      if my_poss_conns.length > 2
        my_coord = [x, y]

        still_possible = []
        forced_connect = []

        my_poss_conns.map do |my_poss_conn|
          nbr_posses = get(poss, nbr_coord(my_coord, my_poss_conn))

          still_possible << nbr_posses.include?(OPPOSITECONNECTION[my_poss_conn])
          forced_connect << ((nbr_posses.length == 2) && nbr_posses.include?(OPPOSITECONNECTION[my_poss_conn]))
        end

        # if still_possible.all? && forced_connect.select { |x| x }.count != 2
        #   puts "all still possible at #{my_coord.inspect}; I am #{my_poss_conns}"
        # end
        # print "at #{my_coord.inspect}; I am "

        if forced_connect.select { |x| x }.count == 2
          # print "(via force [#{forced_connect}]) "
          x = my_poss_conns.zip(forced_connect).filter_map { |c, p| c if p }
          # p x
        else
          # print "(via elim) "
          x = my_poss_conns.zip(still_possible).filter_map { |c, p| c if p }
          # p x
        end
      else
        my_poss_conns
      end
    end
  end
end

# puts si.map(&:join)
last_print_time = -1
cont = true
# pp_arr(poss)
while cont
# 100.times do
  # puts "========="

  poss = determine_once(poss)
  # pp_arr(poss)

  curr_print_time = calc_print_time(posscons_to_states(poss))
  cont = false if curr_print_time == last_print_time
  last_print_time = curr_print_time
end

# puts "---"
# puts so.map{|l|l.join}.join("\n")
puts last_print_time
