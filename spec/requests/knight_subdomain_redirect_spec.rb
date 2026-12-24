require "rails_helper"

RSpec.describe "knight subdomain redirect", type: :request do
  %w[sidquinsaat.com www.sidquinsaat.com].each do |old_host|
    it "temporarily redirects #{old_host} to the same path on the knight subdomain" do
      host! old_host

      get "/tours?status=complete"

      expect(response).to redirect_to("https://knight.sidquinsaat.com/tours?status=complete")
      expect(response).to have_http_status(:found)
    end
  end
end
