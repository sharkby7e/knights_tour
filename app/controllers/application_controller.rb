class ApplicationController < ActionController::Base
  include Pagy::Method

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :redirect_to_knight_subdomain

  private

  # Temporary (302) because the apex will become the portfolio site.
  def redirect_to_knight_subdomain
    return unless %w[sidquinsaat.com www.sidquinsaat.com].include?(request.host)

    redirect_to "https://knight.sidquinsaat.com#{request.fullpath}", status: :found, allow_other_host: true
  end
end
