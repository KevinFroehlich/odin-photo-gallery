class Client
  include HTTParty

  base_uri "https://api.pexels.com"

  def self.collections
    get(
      "/v1/collections",
      headers: {
        "Authorization" => ENV["PEXELS_API_KEY"]
      },
      query: {
        per_page: 80
      }
    )
  end

  def self.collection_media(id)
    get(
      "/v1/collections/#{id}",
      headers: {
        "Authorization" => ENV["PEXELS_API_KEY"]
      },
      query: {
        type: "photos",
        per_page: 80
      }
    )
  end
end
