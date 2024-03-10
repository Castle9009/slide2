# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20161123151826)
class AddKlarnaOrderToSolidusOrder < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_orders, :klarna_order_id, :string
    add_column :spree_orders, :klarna_order_state, :string
  end
end
