# frozen_string_literal: true

module SpreeDirectDebit
  module OrderDecorator
    def self.prepended(base)
      base.state_machine do
        after_transition to: :complete, do: :process_direct_debit_payment
      end
    end

    private

    def process_direct_debit_payment
      return unless complete?

      payments = self.payments.includes(:payment_method)
      payments.each do |payment|
        next unless should_capture_direct_debit_payment?(payment)

        payment.capture!
      end
    end

    def should_capture_direct_debit_payment?(payment)
      payment_method = payment.payment_method
      payment_method&.can_capture?(payment) && payment.valid? && payment_method&.auto_capture? && payment_method&.type == "Spree::PaymentMethod::DirectDebit"
    end
  end
end

Spree::Order.prepend(SpreeDirectDebit::OrderDecorator)
