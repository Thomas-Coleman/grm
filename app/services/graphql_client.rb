require 'faraday'
require 'json'

class GraphQLClient
  def initialize(url, token = nil)
    @url = url
    @token = token
    puts "GraphQLClient initialized with URL: #{@url} and token: #{@token}"
  end

  def query(query_string, variables = {})
    response = client.post(@url) do |req|
      req.body = {
        query: query_string,
        variables: variables
      }.to_json
    end

    response.body
  end

  private

  def client
    @client ||= Faraday.new(
      headers: default_headers
    ) do |f|
      f.request :json
      f.response :json
    end
  end

  def default_headers
    headers = { 'Content-Type' => 'application/json' }
    headers['Authorization'] = "Bearer #{@token}" if @token
    headers
  end
end