class PagesController < ApplicationController
  def show
    @page = Page.published.find_by!(slug: params[:slug])
    render "home" if params[:slug] == "home"
  rescue ActiveRecord::RecordNotFound
    render file: Rails.root.join("public", "404.html"), status: :not_found
  end
end
