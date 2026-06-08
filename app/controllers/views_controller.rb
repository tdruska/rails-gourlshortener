class ViewsController < ApplicationController
  before_action :set_link

  def index
    @start_date = 1.week.ago.to_date
    @end_date = Time.zone.now.to_date
    @views_chart_data = {}

    (@start_date..@end_date).each do |date|
      key = date.strftime("%Y-%m-%d")
      @views_chart_data[key] = 0
    end

    @views = @link.views
    @views.each do |v|
      key = v.created_at.strftime("%Y-%m-%d")

      if @views_chart_data.has_key?(key)
        @views_chart_data[key] += 1
      else
        @views_chart_data[key] = 1
      end
    end
  end

  private

  def set_link
    @link = Link.find(params[:link_id])
  end

  def date_range(start_date, end_date)
    start_date < end_date ? (start_date..end_date).to_a : (start_date..end_date).to_a.reverse
  end
end
