class Spree::PaymentMethod::DirectDebit < Spree::PaymentMethod
  def payment_profiles_supported?
    true
  end

  def authorize(*)
    ActiveMerchant::Billing::Response.new(true, "", {}, {})
  end

  def capture(payment, source, gateway_options)
    ActiveMerchant::Billing::Response.new(true, "", {}, {})
  end

  def void(*)
    ActiveMerchant::Billing::Response.new(true, "", {}, {})
  end

  def cancel(*)
    ActiveMerchant::Billing::Response.new(true, "", {}, {})
  end

  def actions
    %w[capture void]
  end

  def can_capture?(payment)
    [ 'checkout', 'pending' ].include?(payment.state)
  end

  def can_void?(payment)
    payment.state != 'void'
  end

  def source_required?
    false
  end

  def payment_source_class
    nil
  end

  def method_type
    'direct_debit'
  end

  def auto_capture?
    true
  end
end
