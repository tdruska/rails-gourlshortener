class LinksController < ApplicationController
  before_action :set_link, only: %i[ update destroy ]

  def index
    @link = Link.new
    @links = Link.all
  end

  def show

  end

  def new

  end

  def create
    @link = Link.create(link_params)

    if @link.save
      LinksProcessJob.perform_later @link

      redirect_back_or_to root_path
    else
      render :index, status: :unprocessable_entity
    end
  end

  def view
    @link = Link.keyed(params[:key]).first
    unless @link
      redirect_back_or_to root_path
      return
    end

    view = @link.views.build

    if view.save
      redirect_to @link.url, allow_other_host: true
    else
      redirect_back_or_to root_path
    end
  end

  def update

  end

  def destroy

  end

  private

  def set_link
    @link = params[:id]
  end

  def link_params
    params.expect(link: [ :url ])
  end
end
