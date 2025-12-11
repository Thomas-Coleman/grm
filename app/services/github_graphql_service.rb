require_relative'graphql_client'

class GitHubGraphQLService
  GITHUB_API_URL = 'https://api.github.com/graphql'.freeze

  def initialize(token)
    @token = token
  end

  def fetch_repositories(username:)
    puts "Fetching repositories for user: #{username}"
    client = GraphQLClient.new(GITHUB_API_URL, @token)
    query = <<-GRAPHQL
        query GetUserRepositories($username: String!){
            user(login: $username) {
                repositories(first: 100, orderBy: {field: UPDATED_AT, direction: DESC}) {
                nodes {
                    name
                    url
                    description
                    updatedAt
                }
            }
        }
      }
    GRAPHQL

    response = client.query(query, username: username)
    puts response
    response.dig('data', 'user', 'repositories', 'nodes') || []
  end
  
end