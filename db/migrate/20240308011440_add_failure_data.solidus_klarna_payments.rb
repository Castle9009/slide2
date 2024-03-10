# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20161118131826)
class AddFailureData < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_klarna_credit_payments, :response_body, :text
    add_column :spree_klarna_credit_payments, :error_code, :string
    add_column :spree_klarna_credit_payments, :error_messages, :string
    add_column :spree_klarna_credit_payments, :correlation_id, :string
  end
end
