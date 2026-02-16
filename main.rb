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

  def build_tree(array, start_idx = 0, end_idx = array.length - 1)
    return nil if start_idx > end_idx

    mid = (start_idx + end_idx) / 2
    root = Node.new(array[mid])

    root.left = build_tree(array, start_idx, mid - 1)
    root.right = build_tree(array, mid + 1, end_idx)

    root
  end

  # ----------------------------
  # Core Construction
  # ----------------------------

  def insert(value)
    # Empty tree
    if @root.nil?
      @root = Node.new(value)
      return @root
    end

    # Else loop. Go Left, Go Right, find an empty spot, Insert. Or, find the value and break.
    current = @root

    loop do
      if value < current.data
        if current.left.nil?
          current.left = Node.new(value)
          break
        else
          current = current.left
        end
      elsif value > current.data
        if current.right.nil?
          current.right = Node.new(value)
          break
        else
          current = current.right
        end

      # Value already exists
      else
        break
      end
    end

    @root
  end

  def delete(value)
    return if @root.nil?

    current = @root
    parent = nil

    # Find the Value
    while current && current.data != value
      parent = current
      current = if value < current.data
                  current.left
                else
                  current.right
                end
    end

    return unless current # value not found

    # No Children
    if current.left.nil? && current.right.nil?
      if parent.nil?
        @root = nil
      elsif parent.left == current
        parent.left = nil
      else
        parent.right = nil
      end

    # One Child. Attach Child
    elsif current.left.nil? || current.right.nil?
      child = current.left || current.right
      if parent.nil?
        @root = child
      elsif parent.left == current
        parent.left = child
      else
        parent.right = child
      end

      # Two Children. Find Successor before Attaching Child
    else
      # Find in-order successor (leftmost node in right subtree)
      successor_parent = current
      successor = current.right
      while successor.left
        successor_parent = successor
        successor = successor.left
      end

      # Replace current data with successor data
      current.data = successor.data

      # Delete successor node (it has at most one child)
      if successor_parent.left == successor # Case: successor is the left child of its parent
        successor_parent.left = successor.right # Replace the successor with its right child (or nil)
      else # Case: successor is the right child of its parent
        successor_parent.right = successor.right # Replace the successor with its right child (or nil)
      end
    end

    @root
  end

  def include?(value)
    current = @root

    # Go Left, Go Right, Return True when found
    while current
      if value < current.data
        current = current.left
      elsif value > current.data
        current = current.right
      # Found
      else
        return true
      end
    end

    false
  end

  # ----------------------------
  # Traversals
  # ----------------------------

  def level_order
    return enum_for(:level_order) unless block_given?

    queue = [@root]

    until queue.empty?
      current = queue.shift          # Take the first node
      yield current.data             # Yield its value

      queue.push(current.left) if current.left
      queue.push(current.right) if current.right
    end

    self
  end

  def inorder(node = @root, &block)
    return enum_for(:inorder) unless block_given?

    return self if node.nil?

    inorder(node.left, &block)
    yield node.data
    inorder(node.right, &block)

    self
  end

  def preorder(node = @root, &block)
    return enum_for(:preorder) unless block_given?
    return self if node.nil?

    yield node.data
    preorder(node.left, &block)
    preorder(node.right, &block)

    self
  end

  def postorder(node = @root, &block)
    return enum_for(:postorder) unless block_given?
    return self if node.nil?

    postorder(node.left, &block)
    postorder(node.right, &block)
    yield node.data

    self
  end

  # ----------------------------
  # Measurements
  # ----------------------------

  def height(node)
    return -1 if node.nil?

    left_height = height(node.left)
    right_height = height(node.right)

    1 + [left_height, right_height].max
  end

  def depth(value, node = @root, current_depth = 0)
    return nil if node.nil?
    return current_depth if node.data == value

    if value < node.data
      depth(node.left, value, current_depth + 1)
    else
      depth(node.right, value, current_depth + 1)
    end
  end

  def balanced?(node = @root)
    return true if node.nil?

    left_height = height(node.left)
    right_height = height(node.right)

    return false if (left_height - right_height).abs > 1

    balanced?(node.left) && balanced?(node.right)
  end

  def rebalance
    sorted_values = inorder.to_a
    @root = build_tree(sorted_values)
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
end
