code = File.readlines('secret_entrance.txt').map {|e| e.chomp}
counter = 0
code.reduce(50) do |sum,number|
  
  if number.include?('R')
    sum = sum + number.split('R')[1].to_i
  else
    n = sum
    sum = sum - number.split('L')[1].to_i
  end
  counter += sum / 100 if sum > 99
  if sum <= 0 && n != 0
    counter += number.split('L')[1].to_i / 100
    counter += 1 if n - number.split('L')[1].to_i % 100 <= 0
  end
  if n == 0
    counter += sum.abs / 100
  end
  sum = sum % 100
  sum
end

p counter