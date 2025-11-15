source "https://rubygems.org"

ruby "3.3.0"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~>7.1"

gem 'solidus_core', '4.3'
gem 'solidus_admin', '>= 0'
gem 'solidus_backend'
gem 'solidus_api'

gem 'solidus_product_assembly', github: 'solidusio-contrib/solidus_product_assembly'
# gem 'solidus_social'
# gem 'solidus_reports', github: 'solidusio-contrib/solidus_reports'
# gem 'solidus_sale_prices', github: 'solidusio-contrib/solidus_sale_prices'
gem 'solidus_prototypes'
gem 'solidus_sitemap', github: 'solidusio-contrib/solidus_sitemap'
# gem 'solidus_shipstation'
gem 'solidus_klarna_payments', github: 'solidusio-contrib/solidus_klarna_payments'
# gem 'solidus_abandoned_carts', github: 'solidusio-contrib/solidus_abandoned_carts'
gem 'solidus_zip_zones'
# gem "solidus_virtual_gift_card"
# gem 'solidus_afterpay'
# gem 'solidus_related_products'
# gem 'solidus_redirector', github: 'solidusio-contrib/solidus_redirector'
# gem 'solidus_shipments_add_product', github: 'solidusio-contrib/solidus_shipments_add_product'
# gem 'solidus_square', github: 'solidusio-contrib/solidus_square'
# gem 'solidus_drip'
# gem 'solidus_expedited_exchanges', github: 'solidusio-contrib/solidus_expedited_exchanges'
# gem 'solidus_tax_cloud'
# gem 'solidus_gdpr', github: 'solidusio-contrib/solidus_gdpr'
# gem 'solidus_papertrail'
# gem 'solidus_acima', github: 'solidusio-contrib/solidus_acima'
gem 'solidus_affirm', github: 'solidusio-contrib/solidus_affirm'
# gem 'solidus_affirm_v2', github: 'solidusio-contrib/solidus_affirm_v2'
# gem 'solidus_user_guides', github: 'solidusio-contrib/solidus_user_guides'
# gem 'solidus_trackers', github: 'solidusio-contrib/solidus_trackers'
# gem 'solidus_active_shipping', github: "solidusio-contrib/solidus_active_shipping"
gem 'solidus_webhooks'
gem 'solidus_graphql_api'
# gem 'solidus_subscriptions', github: 'solidusio/solidus_subscriptions'
gem 'solidus_i18n'
gem 'rails-i18n'
gem 'kaminari-i18n'

# gem "spree_comments", github: 'spree-contrib/spree_comments'
# gem 'spree_print_invoice', github: 'spree-contrib/spree_print_invoice', branch: 'master'
# gem 'spree_analytics_trackers', '~> 2.0'
# gem 'spree_product_feed', github: 'matthewkennedy/spree_product_feed'
# gem 'spree_sitemap', github: 'spree-contrib/spree_sitemap'
# gem 'spree_virtual_gift_card', github: "ShopFelixGray/spree_virtual_gift_card", branch: '4-0-stable'
# gem 'spree_affirm', :github => "affirm/spree_affirm"

# gem 'spree_gateway', '~> 3.7'
# gem 'spree_mollie_gateway'

# gem 'spree_stripe_terminal', github: 'ShopFelixGray/spree_stripe_terminal'
# gem 'spree_searchkick', github: 'spree-contrib/spree_searchkick'

# gem 'active_shipping'
# gem "spree_shipstation", github: "matthewkennedy/spree_shipstation"
# gem 'spree_social', github: 'spree-contrib/spree_social'
# gem 'spree_avatax_official'
# gem 'spree_taxjar', github: 'spree-contrib/spree_taxjar'
# gem 'spree_product_assembly', github: 'spree-contrib/spree-product-assembly'
# gem 'spree_related_products', github: 'spree-contrib/spree_related_products'


# The original asset pipeline for Rails [https://github.com/rails/sprockets-rails]
gem "sprockets-rails"

# Use postgresql as the database for Active Record
gem "pg", "~> 1.1"

# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"

gem 'haml'
gem "haml-rails", "~> 2.0"
gem 'html2haml'

gem 'dalli'
gem 'paperclip'

group :development, :test do 
	gem 'minitest'
	gem 'autotest'
end

# Gems used only for assets and not required
# in production environments by default.
group :assets do
  gem 'sass-rails'
  gem 'coffee-rails'

  # See https://github.com/sstephenson/execjs#readme for more supported runtimes
  # gem 'therubyracer', :platforms => :ruby

  gem 'uglifier', '>= 1.0.3'
end
# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails"

# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"

# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Redis adapter to run Action Cable in production
# gem "redis", ">= 4.0.1"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ mswin mswin64 mingw x64_mingw jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 1.2"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri mswin mswin64 mingw x64_mingw ]
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"

  # Add speed badges [https://github.com/MiniProfiler/rack-mini-profiler]
  # gem "rack-mini-profiler"

  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara"
  gem "selenium-webdriver"
end
gem "solidus_stripe"
gem "solidus_auth_devise", "~> 2.5"
gem "responders"
gem "canonical-rails"
gem "solidus_support"
gem "truncate_html"
gem "view_component", "~> 3.0"
gem "tailwindcss-rails"

group :test do
  gem "capybara-screenshot", "~> 1.0"
  gem "database_cleaner", "~> 2.0"
end

group :development, :test do
  gem "rspec-rails"
  gem "rails-controller-testing", "~> 1.0.5"
  gem "rspec-activemodel-mocks", "~> 1.1.0"
  gem "factory_bot", ">= 4.8"
  gem "factory_bot_rails"
  gem "ffaker", "~> 2.13"
  gem "rubocop", "~> 1.0"
  gem "rubocop-performance", "~> 1.5"
  gem "rubocop-rails", "~> 2.3"
  gem "rubocop-rspec", "~> 2.0"
end

