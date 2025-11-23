# Create Admin User
if User.find_by(email: 'admin@example.com').nil?
  User.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password', admin: true)
  puts "Admin user created: admin@example.com / password"
end

# Create Pages
pages = [
  { title: "Home", slug: "home", content: "<h1>Welcome to ACE-DHH</h1><p>Association of College Educators – Deaf and Hard of Hearing</p>" },
  { title: "Conference Schedule", slug: "conference-schedule", content: "<h1>2026 Conference Schedule</h1><p>Coming soon...</p>" },
  { title: "Call for Sponsorship 2026", slug: "call-for-sponsorship-2026", content: "<h1>Call for Sponsorship 2026</h1><p>Sponsorship information here.</p>" },
  { title: "Conference Theme", slug: "conference-theme", content: "<h1>Conference Theme</h1><p>Theme description here.</p>" },
  { title: "Conference Registration", slug: "conference-registration", content: "<h1>Conference Registration</h1><p>Registration form link here.</p>" },
  { title: "Payment", slug: "payment", content: "<h1>Payment</h1><p>Purchase options here.</p>" },
  { title: "Presentation Strands", slug: "presentation-strands", content: "<h1>Presentation Strands</h1><p>Overview of presentation categories.</p>" },
  { title: "MLE-SIG", slug: "mle-sig", content: "<h1>Multilingual Education Special Interest Group</h1><p>Details and membership link.</p>" },
  { title: "Hotel Information", slug: "hotel-information", content: "<h1>Hotel Information</h1><p>Booking link and hotel description.</p>" },
  { title: "ACE-DHH Awards", slug: "ace-dhh-awards", content: "<h1>ACE-DHH Awards</h1><p>Award categories and nomination info.</p>" },
  { title: "About Denver, Colorado", slug: "about-denver", content: "<h1>About Denver, Colorado</h1><p>Visitor info and video about Denver.</p>" },
  { title: "Winter 2024 Newsletter", slug: "winter-2024-newsletter", content: "<h1>Winter 2024 Newsletter</h1><p>Link to newsletter.</p>" }
]

pages.each do |page_data|
  Page.find_or_create_by!(slug: page_data[:slug]) do |page|
    page.title = page_data[:title]
    page.content = page_data[:content]
    page.published = true
  end
end

puts "Pages seeded successfully!"
