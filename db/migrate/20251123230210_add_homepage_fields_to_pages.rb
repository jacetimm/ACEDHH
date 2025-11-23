class AddHomepageFieldsToPages < ActiveRecord::Migration[7.2]
  def change
    add_column :pages, :hero_title, :string
    add_column :pages, :hero_cta_text, :string
    add_column :pages, :hero_cta_url, :string
  end
end
