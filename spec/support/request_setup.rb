# frozen_string_literal: true

require 'English'
require 'base64'
require 'sidekiq/web'

RSpec.shared_context 'request setup' do
  def compact_html(html)
    html.gsub(/\n\s*</, '<').gsub(/\n\s*(?<word>\w+)/) { $LAST_MATCH_INFO[:word] }.strip
  end

  def disable_csrf
    if defined?(Sidekiq::Web::CsrfProtection)
      allow_any_instance_of(Sidekiq::Web::CsrfProtection).to receive(:accept?).and_return(true)
    else
      # Sidekiq 8.1 replaced the CSRF token with a check of this header
      header 'Sec-Fetch-Site', 'same-origin'
    end
  end

  let(:app) { Sidekiq::Web }

  before do
    ENV['RACK_ENV'] = 'test'
    env 'rack.session', csrf: Base64.urlsafe_encode64('token')
  end
end
