require "net/http"
require "json"

class BitcoinsController < ApplicationController

  def index
    @bitcoin = params[:bitcoin].to_f
    @bitcoin = 1.0 if @bitcoin <= 0

    url = "https://blockchain.info/ticker"
    uri = URI(url)
    response = Net::HTTP.get(uri)
    bitcoin_data = JSON.parse(response)

    @usd_rate = bitcoin_data["USD"]["last"]
    @usd_value = @usd_rate * @bitcoin
  end

end