class CustomersController < ApplicationController
  def show
    email = params[:id].to_s
    email = URI.decode_www_form_component(email) if email.include?('%')
    
    @customer = Customer.find_by(email: email)
    
    unless @customer
      redirect_to root_path, alert: "Customer with email '#{email}' not found. Please create a bill first."
      return
    end
    
    @bills = @customer.bills.order(created_at: :desc).includes(bill_items: :product)
  end

  def purchases
    email = params[:id].to_s
    email = URI.decode_www_form_component(email) if email.include?('%')
    
    @customer = Customer.find_by(email: email)
    
    unless @customer
      redirect_to root_path, alert: "Customer with email '#{email}' not found. Please create a bill first."
      return
    end
    
    @bills = @customer.bills.order(created_at: :desc).includes(bill_items: :product)
  end
end
