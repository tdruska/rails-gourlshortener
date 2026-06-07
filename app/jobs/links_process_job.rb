class LinksProcessJob < ApplicationJob
  queue_as :default

  def perform(link)
    resp = HTTParty.get(link.url)
    unless resp.code == :ok
      Rails.logger.error "[LinkProcess] Failed to fetch linked page: #{link.url}"
    end

    doc = Nokogiri::HTML5(resp.body)

    link.title = doc.at_css("title").text || ""
    link.description = doc.at_css("meta[property=\"og:description\"]")["content"] || ""
    link.image_url = doc.at_css("meta[property=\"og:image\"]")["content"] || ""

    link.processed = true

    link.save
  rescue ActiveJob::DeserializationError
    Rails.logger.info "[LinkProcess] Failed to deserialize link"
  end

end
