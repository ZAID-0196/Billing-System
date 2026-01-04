class BillingCalculator
  def initialize(bill, items)
    @bill = bill
    @items = items
  end

  def call
    total = 0
    tax_total = 0

    @items.each do |item|
      product = item[:product]
      qty = item[:quantity]

      if product.available_stock < qty
        raise "Insufficient stock for product #{product.product_code}. Available: #{product.available_stock}, Requested: #{qty}"
      end

      price = product.unit_price * qty
      tax = price * product.tax_percentage / 100

      BillItem.create!(
        bill: @bill,
        product: product,
        quantity: qty,
        unit_price: product.unit_price,
        tax_amount: tax,
        total_price: price + tax
      )

      product.update!(available_stock: product.available_stock - qty)

      total += price
      tax_total += tax
    end

    net_price = total + tax_total
    rounded_net_price = net_price.floor

    @bill.update!(
      total_without_tax: total,
      total_tax: tax_total,
      total_amount: net_price,
      rounded_net_price: rounded_net_price,
      balance_amount: @bill.paid_amount - rounded_net_price
    )
  end
end
