Rails.application.config.after_initialize do
  Rails::HTML5::Sanitizer.safe_list_sanitizer.allowed_tags.add "iframe"
  Rails::HTML5::Sanitizer.safe_list_sanitizer.allowed_attributes.merge %w[src width height allowfullscreen frameborder]
end
