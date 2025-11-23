require "test_helper"

class NavbarTest < ActionDispatch::IntegrationTest
  setup do
    # Create necessary pages for navbar links
    Page.create!(title: "Home", slug: "home", published: true, content: "Home")
    Page.create!(title: "Conference Schedule", slug: "conference-schedule", published: true, content: "Schedule")
    Page.create!(title: "Call for Sponsorship 2026", slug: "call-for-sponsorship-2026", published: true, content: "Sponsorship")
    Page.create!(title: "Conference Theme", slug: "conference-theme", published: true, content: "Theme")
    Page.create!(title: "Conference Registration", slug: "conference-registration", published: true, content: "Registration")
    Page.create!(title: "Payment", slug: "payment", published: true, content: "Payment")
    Page.create!(title: "Presentation Strands", slug: "presentation-strands", published: true, content: "Strands")
    Page.create!(title: "MLE-SIG", slug: "mle-sig", published: true, content: "MLE-SIG")
    Page.create!(title: "Hotel Information", slug: "hotel-information", published: true, content: "Hotel")
    Page.create!(title: "ACE-DHH Awards", slug: "ace-dhh-awards", published: true, content: "Awards")
    Page.create!(title: "About Denver, Colorado", slug: "about-denver", published: true, content: "Denver")
    Page.create!(title: "Winter 2024 Newsletter", slug: "winter-2024-newsletter", published: true, content: "Newsletter")
  end

  test "navbar links are valid" do
    get root_path
    assert_response :success

    # Check main links
    assert_select "a[href=?]", root_path, text: "Home"
    assert_select "a[href=?]", page_path("conference-schedule"), text: "Conference Schedule"

    # Check Conference Info dropdown links
    assert_select "a[href=?]", page_path("call-for-sponsorship-2026"), text: "Call for Sponsorship 2026"
    assert_select "a[href=?]", page_path("conference-theme"), text: "Conference Theme"
    assert_select "a[href=?]", page_path("conference-registration"), text: "Conference Registration"
    assert_select "a[href=?]", page_path("payment"), text: "Payment"
    assert_select "a[href=?]", page_path("presentation-strands"), text: "Presentation Strands"
    assert_select "a[href=?]", page_path("mle-sig"), text: "MLE-SIG"
    assert_select "a[href=?]", page_path("hotel-information"), text: "Hotel Information"
    assert_select "a[href=?]", page_path("ace-dhh-awards"), text: "ACE-DHH Awards"
    assert_select "a[href=?]", page_path("about-denver"), text: "About Denver, Colorado"

    # Check Newsletters dropdown links
    assert_select "a[href=?]", page_path("winter-2024-newsletter"), text: "Winter 2024 Newsletter"
  end
end
