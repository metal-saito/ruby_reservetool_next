# frozen_string_literal: true

require "rack/test"
require_relative "../app"

ENV["RACK_ENV"] = "test"

RSpec.configure do |config|
  config.include Rack::Test::Methods

  def app
    ReservationAPI
  end
end

