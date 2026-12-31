# frozen_string_literal: true

# Smoke test for 11-howto-app: the required markers of the app from the
# how-to page "Inky with Ruby".
require_relative "../../bootstrap"

dist = inky_example("11-howto-app")
failures = 0

files = {}
%w[welcome.html welcome.txt receipt.html receipt.txt campaign.html].each do |name|
  path = File.join(dist, name)
  unless File.file?(path)
    warn "11-howto-app: missing #{name}. Run examples/11-howto-app/run.rb first."
    exit 1
  end
  files[name] = File.read(path)
end

# Every data tag is filled: no template syntax is left in an email.
%w[welcome.html receipt.html].each do |name|
  ["{{", "{%"].each do |tag|
    if files[name].include?(tag)
      warn "11-howto-app: found un-rendered '#{tag}' in #{name}"
      failures += 1
    end
  end
end

# The receipt has its data, also in the title that the layout attribute sets.
["NW-20931", "Sumatra Mandheling", "<title>Your receipt for order NW-20931</title>"].each do |marker|
  unless files["receipt.html"].include?(marker)
    warn "11-howto-app: expected \"#{marker}\" in receipt.html"
    failures += 1
  end
end

unless files["welcome.html"].include?("Priya Patel")
  warn '11-howto-app: expected "Priya Patel" in welcome.html'
  failures += 1
end

# Both emails have a plain text part.
%w[welcome.txt receipt.txt].each do |name|
  if files[name].strip.empty?
    warn "11-howto-app: #{name} is empty"
    failures += 1
  end
end

# The theme reached both emails: $primary-color of emails/src/styles/theme.scss.
%w[welcome.html receipt.html].each do |name|
  unless files[name].include?("#6f4e37")
    warn "11-howto-app: expected the theme color #6f4e37 in #{name}"
    failures += 1
  end
end

# render_body put the layout around the body: the footer's unsubscribe link.
unless files["campaign.html"].include?('href="https://northwindcoffee.example/unsubscribe/abc123"') &&
       files["campaign.html"].include?("Unsubscribe")
  warn "11-howto-app: expected the footer's unsubscribe link in campaign.html"
  failures += 1
end

exit 1 if failures.positive?

puts "11-howto-app: ok"
