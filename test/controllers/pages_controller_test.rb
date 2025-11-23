require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @page = Page.create!(title: "Home", slug: "home", published: true, content: "Welcome")
  end

  test "should get show" do
    get page_url(@page.slug)
    assert_response :success
  end
end
