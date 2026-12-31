# frozen_string_literal: true

# 11: howto-app
#
# The app from the how-to page "Inky with Ruby":
# https://github.com/foundation/inky/blob/develop/docs/ruby.md
#
# emails/ is the Northwind Coffee email project of the page: one theme,
# one layout, two partials, and one small file for each email. It is the
# folder that `inky init` makes, so `inky serve` in emails/ previews the
# same files with the sample data in emails/data/.
#
# lib/email_renderer.rb is the EmailRenderer class of the page, as it is
# printed there. It is not the class in src/email_renderer.rb that example
# 09 uses. Both have the same name, so one script loads only one of them.

require_relative "../../bootstrap"
require_relative "lib/email_renderer"

dist = inky_example("11-howto-app")
emails_root = File.join(__dir__, "emails")

# One renderer for the whole app. It gets the folder with the .inky files.
# That folder is also the base_path of every build, so every path in a
# template starts there: the layout is ../layouts/default.html in each
# email, and the partials are ../partials/... in the layout.
renderer = EmailRenderer.new(File.join(emails_root, "src", "emails"))

# An email that is a file. The data comes from emails/data/, the same
# sample files that the preview of the command line tool reads. A hash
# from JSON.parse has string keys, and Inky takes it as it is.
%w[welcome receipt].each do |name|
  data = JSON.parse(File.read(File.join(emails_root, "data", "#{name}.json")))

  result = renderer.render(name, data)

  File.write(File.join(dist, "#{name}.html"), result.html)
  # The renderer builds with plain_text: true, so every email has a plain
  # text part too.
  File.write(File.join(dist, "#{name}.txt"), result.text)

  puts "#{name}: #{result.html.bytesize} bytes html, #{result.text.bytesize} bytes text"
end

# An email that is not a file: the body is a string, such as a newsletter
# that a person writes in an admin screen. render_body puts the layout
# around it, so the body gets the theme, the header and the footer of
# every other email. Build only a body that you trust this way.
campaign = renderer.render_body(
  "<row><column><h1>Hi {{ first_name }}</h1><p>The Kenya AA is back. We roast it on Thursday.</p></column></row>",
  title: "The Kenya AA is back",
  data: {
    first_name: "Priya",
    unsubscribe_url: "https://northwindcoffee.example/unsubscribe/abc123",
  },
)

File.write(File.join(dist, "campaign.html"), campaign.html)

puts "campaign: #{campaign.html.bytesize} bytes html"
