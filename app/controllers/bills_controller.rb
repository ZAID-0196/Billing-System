class BillsController < ApplicationController
  def new
    @bill = Bill.new
    @shop_denominations = ShopDenomination.order(value: :desc)
    if @shop_denominations.empty?
      [500, 50, 20, 10, 5, 2, 1].each do |value|
        ShopDenomination.find_or_create_by!(value: value) { |sd| sd.count = 0 }
      end
      @shop_denominations = ShopDenomination.order(value: :desc)
    end
    @products = Product.order(:product_code)
  end

  def create
    begin
      items_param = params[:items]
      
      if items_param.blank?
        raise "Please add at least one product to the bill"
      end

      customer = Customer.find_or_create_by!(email: params[:email])
      bill = customer.bills.create!(paid_amount: params[:paid_amount].to_f)

      items = []
      
      items_param.each do |key, item_params|
        next if item_params.blank?
        
        item_hash = if item_params.is_a?(ActionController::Parameters)
          item_params.permit(:product_code, :quantity).to_h
        elsif item_params.is_a?(Hash)
          item_params
        else
          {}
        end
        
        product_code = (item_hash[:product_code] || item_hash["product_code"] || "").to_s.strip
        quantity_str = (item_hash[:quantity] || item_hash["quantity"] || "").to_s.strip
        
        next if product_code.blank? || quantity_str.blank?
        
        next if product_code == "Select Product ID" || product_code.empty?
        
        product = Product.find_by(product_code: product_code)
        unless product
          raise "Product '#{product_code}' not found. Available: #{Product.pluck(:product_code).join(', ')}"
        end
        
        items << {
          product: product,
          quantity: quantity_str.to_i
        }
      end

      if items.empty?
        raise "Please add at least one valid product. Make sure you select a Product ID from the dropdown and enter a Quantity."
      end

      BillingCalculator.new(bill, items).call

      if params[:shop_denominations].present?
        params[:shop_denominations].each do |value, count|
          ShopDenomination.find_or_initialize_by(value: value.to_i).update!(count: count.to_i)
        end
      end

      bill.reload
      rounded_balance = bill.balance_amount.to_f.floor
      
      if rounded_balance > 0
        available_denominations = ShopDenomination.where("count > 0").map do |sd|
          { value: sd.value, count: sd.count }
        end

        balance_denominations = DenominationCalculator.new(rounded_balance, available_denominations).call

        balance_denominations.each do |value, count|
          bill.denominations.create!(value: value, count: count)
          shop_denom = ShopDenomination.find_by(value: value)
          shop_denom.update!(count: [shop_denom.count - count, 0].max) if shop_denom
        end
      end

      SendInvoiceJob.perform_later(bill.id)

      redirect_to bill_path(bill), notice: "Bill generated successfully!"
    rescue => e
      redirect_to new_bill_path, alert: "Error creating bill: #{e.message}"
    end
  end

  def show
    @bill = Bill.find(params[:id])
  end
end
