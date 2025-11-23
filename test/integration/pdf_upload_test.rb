require "test_helper"

class PdfUploadTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:two) # Admin
    sign_in @user
    @page = Page.create!(title: "PDF Test", slug: "pdf-test-#{SecureRandom.hex(4)}", published: true, content: "PDF Test")
  end

  test "can attach pdf to page" do
    # Create a dummy PDF
    pdf_path = Rails.root.join("test/fixtures/files/test.pdf")
    FileUtils.mkdir_p(File.dirname(pdf_path))
    File.open(pdf_path, "wb") { |f| f.write("dummy pdf content") }

    blob = ActiveStorage::Blob.create_and_upload!(
      io: File.open(pdf_path),
      filename: "test.pdf",
      content_type: "application/pdf"
    )

    attachment = ActionText::Attachment.from_attachable(blob)
    @page.content.body = "<div>PDF Test #{attachment}</div>"
    @page.save!
    assert @page.content.embeds.attached?
    assert_equal "test.pdf", @page.content.embeds.first.filename.to_s
  end
end
