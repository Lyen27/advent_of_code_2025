ranges = File.read('gift_shop.txt').split(',')

invalid_ids = []

def is_invalid?(id)
  i = 1
  flag = false
  half = id.length/2
  until i == half + 1
    period = id[0..i - 1]
    if id.scan(period).length * i == id.length
      flag = true
      break
    end
    i += 1
  end
  flag
end

ranges.each do |range|
  current_id = range.split('-')[0].to_i
  final_id = range.split('-')[1].to_i

  until current_id == final_id + 1
    invalid_ids << current_id if is_invalid?(current_id.to_s)
    current_id += 1
  end
end

sum = invalid_ids.reduce {|sum,id| sum += id}
p sum