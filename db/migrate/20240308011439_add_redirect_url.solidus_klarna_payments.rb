# frozen_string_literal: true

# This migration comes from solidus_klarna_payments (originally 20161111131826)
class AddRedirectUrl < ActiveRecord::Migration[5.2]
  def change
    add_column :spree_klarna_credit_payments, :redirect_url, :string
  end
end
