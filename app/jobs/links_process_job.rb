class LinksProcessJob < ApplicationJob
  queue_as :default

  def perform(link)

  end
end
