require "test_helper"

class HomepageTest < ActionDispatch::IntegrationTest
  setup do
    Page.create!(title: "Home", slug: "home", published: true, content: "Home")
    Page.create!(title: "Conference Registration", slug: "conference-registration", published: true, content: "Registration")
    Page.create!(title: "Payment", slug: "payment", published: true, content: "Payment")
    Page.create!(title: "Conference Schedule", slug: "conference-schedule", published: true, content: "Schedule")
  end

  test "homepage renders custom template" do
    get root_path
    assert_response :success
    assert_select "h1", "ACEDHH Announcement – Updated"
    assert_select "h2", "Guiding Questions for Proposals"
    assert_select "h3", "Vision Statement"
    assert_select "h3", "Mission Statement"
    assert_select "h2", "2026 Conference"
    assert_select "h2", "MLE-SIG"
    assert_select "h2", "Contact Us"
  end

  test "footer contains correct links" do
    get root_path
    assert_select "footer" do
      assert_select "a[href='mailto:pub.acedhh@gmail.com']"
      assert_select "a[href=?]", page_path("conference-registration")
      assert_select "a[href=?]", page_path("payment")
      assert_select "button", "Accept"
    end
  end
end
