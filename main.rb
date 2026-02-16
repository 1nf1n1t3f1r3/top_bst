# frozen_string_literal: true

class Node
  attr_accessor :data, :left, :right

  def initialize(data, left = nil, right = nil)
    @data = data
    @left = left
    @right = right
  end
end

class Tree
  attr_accessor :root

  def initialize(array)
    @root = build_tree(array.uniq.sort)
  end

  # ----------------------------
  # Core Construction
  # ----------------------------

  def insert(value)
    # TODO
  end

  def delete(value)
    # TODO
  end

  def include?(value)
    current = @root

    while current
      return true if value == current.data

      current = value < current.data ? current.left : current.right
    end

    false
  end

  # ----------------------------
  # Traversals
  # ----------------------------

  def level_order
    return enum_for(:level_order) unless block_given?

    # TODO: (use queue)
    self
  end

  def inorder(node = @root, &block)
    return enum_for(:inorder, node) unless block_given?

    # TODO
    self
  end

  def preorder(node = @root, &block)
    return enum_for(:preorder, node) unless block_given?

    # TODO
    self
  end

  def postorder(node = @root, &block)
    return enum_for(:postorder, node) unless block_given?

    # TODO
    self
  end

  # ----------------------------
  # Measurements
  # ----------------------------

  def height(value)
    # TODO
  end

  def depth(value)
    # TODO
  end

  def balanced?
    # TODO
  end

  def rebalance
    # TODO
  end

  # ----------------------------
  # Visualization (given)
  # ----------------------------

  def pretty_print(node = @root, prefix = '', is_left: true)
    return unless node

    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", is_left: true)
  end

  private

  def build_tree(array, start_idx = 0, end_idx = array.length - 1)
    return nil if start_idx > end_idx

    mid = (start_idx + end_idx) / 2
    root = Node.new(array[mid])

    root.left = build_tree(array, start_idx, mid - 1)
    root.right = build_tree(array, mid + 1, end_idx)

    root
  end
end
