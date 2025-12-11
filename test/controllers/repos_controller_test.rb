require "test_helper"

class ReposControllerTest < ActionDispatch::IntegrationTest
  test "should get list of repositories" do
    get repos_index_url, params: { username: 'Thomas-Coleman' }
    assert_response :success
  end
end
