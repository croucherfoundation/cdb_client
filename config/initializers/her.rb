require 'faraday'
require 'json'
require 'her'
require 'her/middleware/json_api_parser'

api_url = ENV['CORE_API_URL']

CDB = Her::API.new
CDB.setup url: api_url do |c|
  # Request: encode JSON manually
  c.request :json
  if ENV['CORE_SCHOOL_API_TOKEN'].present?
    c.headers['Authorization'] = "Bearer #{ENV['CORE_SCHOOL_API_TOKEN']}"
  end
  if ENV['CORE_SCHOOL_API_ACTOR'].present?
    c.headers['X-Croucher-Actor'] = ENV['CORE_SCHOOL_API_ACTOR']
  end

  # Response: parse JSON API
  c.use Her::Middleware::JsonApiParser

  # Adapter
  c.adapter Faraday.default_adapter
end
