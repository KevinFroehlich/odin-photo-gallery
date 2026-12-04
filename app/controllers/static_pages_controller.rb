class StaticPagesController < ApplicationController
  def index
    if params[:id].present?
      response = Client.collection_media(params[:id])
      @photos = response.parsed_response["media"]
      Rails.logger.debug response.parsed_response.inspect
    else
      @photos = []
    end
  end
end
