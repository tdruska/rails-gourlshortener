class LinkProcessRecurringJob < ApplicationJob
  queue_as :default

  def perform
    Link.unprocessed.each do |link|
      link.processing!

      scraped = LinkHelper.scrape_link(link)
      link.update(scraped.merge({ status: "processed" }))
    end
  end
end
