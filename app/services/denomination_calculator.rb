class DenominationCalculator
  def initialize(amount, available_denominations)
    @amount = amount
    @denominations = available_denominations.sort_by { |d| -d[:value] }
  end

  def call
    result = {}

    @denominations.each do |denom|
      count = [@amount / denom[:value], denom[:count]].min
      next if count.zero?

      result[denom[:value]] = count
      @amount -= denom[:value] * count
    end

    result
  end
end
