class SendInvoiceJob < ApplicationJob
  queue_as :default

  def perform(bill_id)
    BillMailer.invoice(Bill.find(bill_id)).deliver_now
  end
end
