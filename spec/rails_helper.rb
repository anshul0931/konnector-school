# This file is copied to spec/ when you run 'rails generate rspec:install'
require 'spec_helper'

ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'

# Prevent database truncation if the environment is production
abort("The Rails environment is running in production mode!") if Rails.env.production?

require 'rspec/rails'

# -----------------------------
# DATABASE SCHEMA CHECK
# -----------------------------
begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

# -----------------------------
# RSpec CONFIGURATION
# -----------------------------
RSpec.configure do |config|
  # Fixtures path
  config.fixture_paths = [
    Rails.root.join('spec/fixtures')
  ]

  # Use transactions for tests
  config.use_transactional_fixtures = true

  # Infer spec type from file location (IMPORTANT)
  config.infer_spec_type_from_file_location!

  # Filter Rails gems from backtrace
  config.filter_rails_from_backtrace!

  # -----------------------------
  # DEVISE HELPERS (CRITICAL)
  # -----------------------------
  config.include Devise::Test::IntegrationHelpers, type: :request
  config.include Devise::Test::IntegrationHelpers, type: :system
end
