class LinksController < ApplicationController
  def index
    @link = Link.new
    @links = Link.processed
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

  def update

  end

  def destroy

  end

  private

  def link_params
    params.expect(link: [ :url ])
  end
end
