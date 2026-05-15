# create a ruby method to calculate factorial
def factorial(n)
  if n < 0
    return "Factorial is not defined for negative numbers"
  elsif n == 0 || n == 1
    return 1
  else
    result = 1
    (2..n).each do |i|
      result *= i
    end
    return result
  end
end



