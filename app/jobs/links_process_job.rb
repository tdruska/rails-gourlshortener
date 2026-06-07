class LinksProcessJob < ApplicationJob
  queue_as :default

  def perform(link)
    return if link.processed? or link.processing?
    link.processing!

    scraped = LinkHelper.scrape_link(link)
    link.update(scraped.merge({ status: "processed" }))
  rescue ActiveJob::DeserializationError
    Rails.logger.info "[LinkProcess] Failed to deserialize link"
  end

end
