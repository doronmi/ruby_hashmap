require_relative "./node"

# LinkedList class
class LinkedList # rubocop:disable Metrics/ClassLength
  def initialize
    @head  = nil # head node
    @tail  = nil # tail node
  end

  # adds a new node containing value to the end of the list.
  def append(value)
    new_node = Node.new(value, nil)

    # if this is the first item in the list, just add a new node and make it both head and tail
    if @tail.nil?
      @head = new_node
    else # Otherwise make the new node the tail
      @tail.next_node = new_node
    end
    @tail = new_node
  end

  # adds a new node containing value to the start of the list.
  def prepend(value)
    new_node = Node.new(value, nil)

    # if this is the first item in the list, just add a new node and make it both head and tail
    if @tail.nil?
      @head = new_node
      @tail = new_node
    else # Otherwise make the new node the tail
      new_node.next_node = @head
      @head = new_node
    end
  end

  # returns the total number of nodes in the list.
  def size
    return 0 if @head.nil?

    count = 1
    node = @head
    until node.next_node.nil?
      count += 1
      node = node.next_node
    end
    count
  end

  # return the value of the first node in the list. If the list is empty, it should return nil.
  def head
    @head&.value
  end

  # return the value of the final node in the list. If the list is empty, it should return nil.
  def tail
    @tail&.value
  end

  # return the value of the node at the given index. If there’s no node at the given index, it should return nil.
  def value_at(index)
    return nil if @head.nil? || index > (size - 1)
    return @head.value if index.zero?

    node = @head
    index.times do
      node = node.next_node
    end
    node.value
  end

  # return the value of the node at the given index. If there’s no node at the given index, it should return nil.
  def node_at(index)
    return nil if @head.nil? || index > (size - 1)
    return @head.value if index.zero?

    node = @head
    index.times do
      node = node.next_node
    end
    node
  end

  # remove the head node from the list and return that node’s value. If called on an empty list, it should just return nil. # rubocop:disable Layout/LineLength
  def pop
    return nil if @head.nil?

    val = @head.value
    @head = @head.next_node
    val
  end

  # returns true if the passed in value is in the list and otherwise returns false.
  def contains?(value)
    return nil if @head.nil?

    node = @head
    until node.nil?
      return true if node.value == value

      node = node.next_node
    end
    false
  end

  # returns the index of the node containing the value. If the value isn’t found, it should return nil.
  # If more than one node has a value matching the given value, it should return the index of the first node with
  # the matching value.
  def index(value)
    return nil if @head.nil?

    node = @head
    index = 0
    until node.nil?
      return index if node.value == value

      index += 1
      node = node.next_node
    end
    nil
  end

  # returns the index of the node containing the key and the node's value. If the value isn’t found, it returns nil.
  def key_index_and_value(key)
    return nil if @head.nil?

    node = @head
    index = 0
    until node.nil?
      return [index, node.value[:k]] if node.value[:k] == key

      index += 1
      node = node.next_node
    end
    nil
  end

  # represent your LinkedList objects as strings, so you can print them out and preview them in the console.
  # If the list is empty, it should return an empty string. The format should be:
  # ( value ) -> ( value ) -> ( value ) -> nil.
  def to_s
    return "" if @head.nil?

    node = @head
    res = ""
    until node.nil?
      res << "( #{node.value} ) -> "
      node = node.next_node
    end
    res << "nil"
  end

  # insert new nodes with the given values at the given index
  def insert_at(index, *values)
    raise IndexError if index.negative? || index >= size

    current_node = node_at(index)
    prev_node = index.zero? ? nil : node_at(index - 1)
    values.each do |val|
      new_node = Node.new(val, nil)
      prev_node.next_node = new_node unless prev_node.nil?
      prev_node = new_node
    end
    prev_node.next_node = current_node
    nil
  end

  # removes the node at the given index. If the given index is out of bounds (below 0 or greater than or equal to the
  # list’s size), raise an IndexError.
  def remove_at(index)
    raise IndexError if index.negative? || index >= size

    if index.zero? # remove first node
      pop
    else
      prev_node = node_at(index - 1)
      next_node = index == size - 1 ? nil : node_at(index + 1)
      prev_node.next_node = next_node
    end
  end

  def arr_of_keys
    node = @head
    arr = []
    until node.nil?
      arr << node.value[:k]
      node = node.next_node
    end
    arr
  end

  def arr_of_values
    node = @head
    arr = []
    until node.nil?
      arr << node.value[:v]
      node = node.next_node
    end
    arr
  end

  def arr_of_kv_pairs
    node = @head
    arr = []
    until node.nil?
      arr << node.value
      node = node.next_node
    end
    arr
  end
end
