class ViewsController < ApplicationController
  before_action :set_link

  def index
    @views = @link.views

    @views_chart_data = {}
    unless @views.empty?
      @views.each do |v|
        key = v.created_at.strftime("%Y-%m-%d")

        if @views_chart_data.has_key?(key)
          @views_chart_data[key] += 1
        else
          @views_chart_data[key] = 1
        end
      end
    end
  end

  private

  def set_link
    @link = Link.find(params[:link_id])
  end
end
