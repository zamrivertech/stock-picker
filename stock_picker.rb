
def stock_picker(prices)

  original_prices = prices.dup

  max_price = prices.max
  low_price = prices.min
  max_price_date = prices.index(max_price) 
  low_price_date = prices.index(low_price) 

  while max_price_date < low_price_date 

      prices.delete(max_price)
      prices.delete(low_price)

      max_price = prices.max
      low_price = prices.min
      break

  end
  
  p [original_prices.index(low_price), original_prices.index(max_price)]

end  

stock_picker([17, 3, 6, 9, 15, 8, 6, 1, 10])
# => [1, 4]

stock_picker([5, 3, 8, 2, 10, 1, 12])
# => [5, 6]

stock_picker([4, 7, 1, 9, 2, 11])
# => [2, 5]

