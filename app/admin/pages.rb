ActiveAdmin.register Page do
  permit_params :title, :slug, :published, :content, :hero_title, :hero_cta_text, :hero_cta_url, :guiding_questions, :about_content, :vision_content, :mission_content, :mle_content

  index do
    selectable_column
    id_column
    column :title
    column :slug
    column :published
    column :created_at
    actions
  end

  filter :title
  filter :slug
  filter :published
  filter :created_at

  form do |f|
    f.inputs do
      f.input :title
      f.input :slug
      f.input :published
      li class: "input" do
        label :content, class: "label"
        f.rich_text_area :content
      end
    end

    f.inputs "Homepage Sections (Only for Home Page)" do
      f.input :hero_title
      f.input :hero_cta_text
      f.input :hero_cta_url

      li class: "input" do
        label :guiding_questions, class: "label"
        f.rich_text_area :guiding_questions
      end

      li class: "input" do
        label :about_content, class: "label"
        f.rich_text_area :about_content
      end

      li class: "input" do
        label :vision_content, class: "label"
        f.rich_text_area :vision_content
      end

      li class: "input" do
        label :mission_content, class: "label"
        f.rich_text_area :mission_content
      end

      li class: "input" do
        label :mle_content, class: "label"
        f.rich_text_area :mle_content
      end
    end
    f.actions
  end

  show do
    attributes_table do
      row :title
      row :slug
      row :published
      row :content do |page|
        page.content
      end
      row :created_at
      row :updated_at
    end
  end
end
