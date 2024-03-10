# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20161118151826)
class AddKlarnaSessionToOrder < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_orders, :klarna_session_id, :text
    add_column :spree_orders, :klarna_client_token, :string
    add_column :spree_orders, :klarna_session_expires_at, :datetime
  end
end
