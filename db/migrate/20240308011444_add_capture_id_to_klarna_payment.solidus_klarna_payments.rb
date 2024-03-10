# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20170404101010)
class AddCaptureIdToKlarnaPayment < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_klarna_credit_payments, :capture_id, :string
  end
end
