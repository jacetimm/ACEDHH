class Page < ApplicationRecord
  has_rich_text :content
  has_rich_text :guiding_questions
  has_rich_text :about_content
  has_rich_text :vision_content
  has_rich_text :mission_content
  has_rich_text :mle_content

  validates :title, :slug, presence: true
  validates :slug, uniqueness: true

  scope :published, -> { where(published: true) }

  def self.ransackable_attributes(auth_object = nil)
    [ "content", "created_at", "id", "published", "slug", "title", "updated_at", "hero_title", "hero_cta_text", "hero_cta_url" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "rich_text_content" ]
  end
end
