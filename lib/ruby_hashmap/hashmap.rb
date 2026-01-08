require_relative "./linked_list"

# this is the main HashMap class
class HashMap
  def initialize(load_factor, capacity)
    @load_factor = load_factor
    @capacity = capacity
    # each bucket is made of a linked list of elements (use block notation to enforce different list objects)
    @buckets = Array.new(@capacity) { LinkedList.new }
    @number_of_entries = 0
  end

  # takes a key and produces a hash code with it
  def hash(key, bucket_arr = @buckets)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
    hash_code % bucket_arr.size
  end

  # takes two arguments, the first is a key and the second is a value that is assigned to this key. If a key already
  # exists, then the old value is overwritten or we can say that we update the key’s value
  def set(key, value)
    set_for_arr(key, value, @buckets)
  end

  # this is separated to allow resizing
  def set_for_arr(key, value, bucket_arr) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    hash_value = hash(key, bucket_arr)
    kv_pair = kv(key, value)
    list = bucket_arr[hash_value]
    index_and_value = nil
    if list.head.nil? # list is empty
      list.append(kv_pair)
      @number_of_entries += 1
    else
      index_and_value = list.key_index_and_value(key)
      if index_and_value.nil? # there is no such key
        list.append(kv_pair)
        @number_of_entries += 1
      else # set the value (even if they are the same)
        list.node_at(index_and_value[0]).value = kv_pair
      end
    end
    grow_hashmap if @number_of_entries > @capacity * @load_factor
  end

  # return a Ruby Hash with the key and value (we store the hashes as nodes in the bucket lists)
  def kv(key, value)
    Hash[k: key, v: value]
  end

  # takes one argument as a key and returns the value that is assigned to this key. If key is not found, return nil.
  def get(key)
    hash_value = hash(key)
    list = @buckets[hash_value]
    index_and_value = list.key_index_and_value(key)
    index_and_value[1]
  end

  # takes a key as an argument and returns true or false based on whether or not the key is in the hash map.
  def has?(key)
    hash_value = hash(key)
    list = @buckets[hash_value]
    index_and_value = list.key_index_and_value(key)
    !index_and_value.nil?
  end

  # takes a key as an argument. If the given key is in the hash map, it should remove the entry with that key and
  # then return the deleted entry’s value. If the key isn’t in the hash map, it should return nil.
  def remove(key)
    hash_value = hash(key)
    list = @buckets[hash_value]
    return nil if list.nil?

    index_and_value = list.key_index_and_value(key)
    return nil if index_and_value.nil?

    list.remove_at(index_and_value[0])
    @number_of_entries -= 1
    index_and_value[1]
  end

  # returns the number of stored keys in the hash map.
  def length
    @number_of_entries
  end

  # removes all entries in the hash map.
  def clear
    @buckets = Array.new(@capacity, LinkedList.new)
  end

  # returns an array containing all the keys inside the hash map.
  def keys
    arr = []
    @buckets.each do |list|
      arr << list.arr_of_keys
    end
    arr.flatten
  end

  # returns an array containing all the values.values returns an array containing all the values.
  def values
    arr = []
    @buckets.each do |list|
      arr << list.arr_of_values
    end
    arr.flatten
  end

  # returns an array that contains each key, value pair.
  def entries
    arr = []
    @buckets.each do |list|
      arr << list.arr_of_kv_pairs
    end
    arr
  end

  # grow the hashmap array
  def grow_hashmap
    # create new array double the size
    @capacity *= 2
    new_array = Array.new(@capacity) { LinkedList.new }

    # populate the new array with all the keys and values (rehashing)
    temp_counter = @number_of_entries
    @buckets.each do |list|
      kv_pairs_array = list.arr_of_kv_pairs
      kv_pairs_array.each do |kv_hash|
        set_for_arr(kv_hash[:k], kv_hash[:v], new_array)
      end
    end

    # replace the arrays
    @buckets = new_array
    @number_of_entries = temp_counter
  end
end
