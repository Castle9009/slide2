# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20211015074811)
class AddKlarnaCustomerTokenToSpreeUser < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_users, :klarna_customer_token, :string
  end
end
