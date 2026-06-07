module LinkHelper
  extend self

  def scrape_link(link)
    resp = HTTParty.get(link.url)
    unless resp.code == :ok
      Rails.logger.error "[LinkProcess] Failed to fetch linked page: #{link.url}"
      return {
        title: "",
        description: "",
        image_url: ""
      }
    end

    doc = Nokogiri::HTML5(resp.body)
    {
      title: doc.at_css("title").text || "",
      description: doc.at_css("meta[property=\"og:description\"]")["content"] || "",
      image_url: doc.at_css("meta[property=\"og:image\"]")["content"] || ""
    }
  end
end
