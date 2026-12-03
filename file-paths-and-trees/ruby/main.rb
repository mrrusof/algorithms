#!/usr/bin/env ruby

def paths_to_tree(paths)
  tree = {}

  paths.each do |path|
    comps = path.split('/')
    curr = tree
    comps[1..-1]&.each do |comp|
      curr[comp] ||= {}
      curr = curr[comp]
    end
    curr[:path] = true  # ***
  end

  return tree
end

def pretty_tree(tree, margin=0, parent='/')
  is_path = tree[:path] ? ' (path)' : ''  # ***
  puts("#{' ' * margin}#{parent}#{is_path}")

  tree.keys.each do |key|
    next if key == :path  # ***
    pretty_tree(tree[key], margin + 2, key)
  end
end

def do_tree_to_paths(tree, path, paths)
  if tree[:path]
    if path.empty?
      paths << '/'
    else
      paths << "/#{path.join('/')}"
    end
  end

  tree.keys.each do |key|
    next if key == :path

    path.push(key)
    do_tree_to_paths(tree[key], path, paths)
    path.pop()
  end
end

def tree_to_paths(tree)
  paths = []
  do_tree_to_paths(tree, [], paths)
  return paths
end

[
  [
    '/',
    '/tmp/tmux1000/default',
    '/tmp/snap',
    '/tmp/snap/firefox',
    '/tmp/snap/thunderbird'
  ]
].each do |paths|
  puts('****************************************')
  puts('PART 1')

  tree = paths_to_tree(paths)
  pretty_tree(tree)

  puts('****************************************')
  puts('PART 2')

  reconstructed_paths = tree_to_paths(tree)
  reconstructed_paths.each { |p| puts(p) }
end
