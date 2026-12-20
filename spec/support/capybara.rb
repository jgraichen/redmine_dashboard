# frozen_string_literal: true

require 'capybara/rails'
require 'capybara/rspec'
require 'capybara/cuprite'

Capybara.default_host = 'http://example.org'
Capybara.default_max_wait_time = 15

# Cuprite talks to Chrome directly via CDP and needs no chromedriver. It
# uses the Chrome or Chromium found on the system; set BROWSER_PATH to
# use a specific binary.
Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(
    app,
    window_size: [1280, 1024],
    headless: %w[0 no off false].exclude?(ENV.fetch('HEADLESS', nil)),
    process_timeout: 30,
    timeout: 15,
    # Pin locale and timezone so have same behavior everywhere
    env: {
      'TZ' => 'UTC',
      'LANG' => 'en_US.UTF-8',
      'LANGUAGE' => 'en_US'
    },
    browser_options: {
      'lang' => 'en-US',
      'accept-lang' => 'en-US,en',
      **(ENV['CI'] ? {'no-sandbox' => nil} : {})
    },
  )
end

Capybara.javascript_driver = :cuprite
