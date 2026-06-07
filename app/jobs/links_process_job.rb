class LinksProcessJob < ApplicationJob
  queue_as :default

  def perform(link)
    return if link.processed? or link.processing?
    link.processing!

    scraped = LinkHelper.scrape_link(link)
    if scraped
      link.update(
        title: scraped[:title],
        description: scraped[:description],
        image_url: scraped[:image_url],
        status: :processed
      )
    else
      link.failed_processing!
    end
  rescue ActiveJob::DeserializationError
    Rails.logger.info "[LinkProcess] Failed to deserialize link"
  end
end
