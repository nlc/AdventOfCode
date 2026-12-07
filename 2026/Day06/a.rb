require 'set'

input = File.readlines('input.txt', chomp: true)
sample = File.readlines('sample.txt', chomp: true)

# source = sample
source = input

nodes = {}
links = Set.new
source.each do |line|
  p, qs = line.split(/-/)
  p = p.to_i
  qs.split(/,/).each do |q|
    q = q.to_i
    nodes[p] = [] unless nodes.key?(p)
    nodes[q] = [] unless nodes.key?(q)

    nodes[p] << q
    nodes[q] << p

    links.add([p, q].sort)
  end
end

def classify(links)
  nbrs = {}
  links.each do |p, q|
    nbrs[p] = [] unless nbrs.key?(p)
    nbrs[q] = [] unless nbrs.key?(q)
    nbrs[p] << q
    nbrs[q] << p
  end
  corners, edges, faces = [2, 3, 4].map { |n| nbrs.filter_map { |p, qs| p if qs.uniq.length == n } }

  [corners, edges, faces]
end

# Peel the grid like an onion
def peel(links)
  layer_of = {}

  corners, = []
  edges = []
  faces = []
  layer_index = 0
  while links.length > 1
    corners, edges, faces = classify(links)

    (corners + edges).each do |node|
      layer_of[node] = layer_index
    end

    links.delete_if do |p, q|
      (corners.include?(p)) || (edges.include?(p)) || (corners.include?(q)) || (edges.include?(q))
    end

    layer_index += 1
  end

  faces.each do |node|
    layer_of[node] = layer_index
  end

  layer_of
end

def ccw(c)
  x, y = c

  result =
    if x > 0 && (x.abs > y.abs)
      [x, y + 1]
    elsif y > 0 && (y.abs > x.abs)
      [x - 1, y]
    elsif x < 0 && (x.abs > y.abs)
      [x, y - 1]
    elsif y < 0 && (y.abs > x.abs)
      [x + 1, y]
    elsif x == y
      [x - (x / x.abs), y]
    elsif x == -y
      [x, y - (y / y.abs)]
    else
      raise "look at ccw(#{c.inspect})"
    end
end

layer_of_node = peel(links)
max_layer = layer_of_node.values.max
nodes_in_layer = layer_of_node.group_by { |_, l| l }.map { |g, ns| ns.map { |n, l| n}}

core = nodes_in_layer[max_layer].first # assumes squareness
coord_of_node = { core => [0, 0] }
curr_layer = max_layer

dir_ind_node = nil

anchor = core
while curr_layer >= 0
  p "curr_layer = #{curr_layer}"

  if curr_layer == max_layer
    nil
  else
    if curr_layer == max_layer - 1
      p dir_ind_node = (nodes[anchor] & nodes_in_layer[curr_layer]).min # arbitrarily set ccw dir
    else
      dir_ind_node = (nodes[dir_ind_node] & nodes[anchor]).select { |n| layer_of_node[n] == curr_layer }.first
    end

    curr_coord = ccw(coord_of_node[anchor])
    coord_of_node[dir_ind_node] = curr_coord

    unvisited = Set.new(nodes_in_layer[curr_layer])
    unvisited.delete(anchor)
    unvisited.delete(dir_ind_node)

    curr_node = dir_ind_node
    while unvisited.length > 0
      curr_node = nodes[curr_node].select { |n| unvisited.include?(n) }.first
      curr_coord = ccw(curr_coord)
      coord_of_node[curr_node] = curr_coord

      unvisited.delete(curr_node)
    end
  end

  anchor = nodes[anchor].select { |n| layer_of_node[n] == curr_layer - 1 }.min
  coord_of_node[anchor] = [1 + max_layer - curr_layer, 0] unless anchor.nil?
  curr_layer = curr_layer - 1
end

p psa = coord_of_node[1]
p psb = coord_of_node[2]
p psc = coord_of_node[3]
pta = [47, 30]
ptb = [29, 59]
ptc = [56, 35]

p pz = coord_of_node[2026]

