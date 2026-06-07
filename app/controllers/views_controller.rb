class ViewsController < ApplicationController
  before_action :set_link

  def create
    view = @link.views.build

    if view.save
      redirect_to @link.url
    else
      redirect_back_or_to root_path
    end
  end

  private

  def set_link
    @link = params[:link_id]
  end
end
