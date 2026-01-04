class BillMailer < ApplicationMailer
  def invoice(bill)
    @bill = bill
    mail(to: bill.customer.email, subject: "Your Purchase Invoice")
  end
end
