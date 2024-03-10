# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20220126165156)
class AddCustomerTokenToSpreeKlarnaCreditPayments < ActiveRecord::Migration[6.1]
  def change
    add_column :spree_klarna_credit_payments, :customer_token, :string
  end
end
