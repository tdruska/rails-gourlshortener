class LinkProcessRecurringJob < ApplicationJob
  queue_as :default

  def perform
    Link.unprocessed.each do |link|
      link.processing!

      scraped = LinkHelper.scrape_link(link)
      if scraped
        link.update(
          title: scraped[:title],
          description: scraped[:description],
          image_url: scraped[:image_url]
        )

        link.processed!
      else
        link.failed_processing!
      end
    end
  end
end
