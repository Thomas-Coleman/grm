require_relative '../services/github_graphql_service'

class ReposController < ApplicationController
  before_action :set_github_service, only: [:index]

  def index
    if params[:username].present?
      @repos = @github_service.fetch_repositories(username: params[:username])
    else
      @repos = []
    end 
  end

  private

  def set_github_service
    @github_service = GitHubGraphQLService.new(ENV['GH_API_TOKEN'])
  end
end
