# frozen_string_literal: true

require "cgi/escape"
require "inky"

# Builds the emails of the app. One instance for the whole app.
class EmailRenderer
  # emails_dir: the folder with the .inky files (emails/src/emails)
  # variables:  theme values from your settings, such as a brand color
  def initialize(emails_dir, variables: {})
    @emails_dir = emails_dir
    @variables = variables
  end

  # An email that is a file: render("receipt", {...}) builds receipt.inky.
  def render(name, data = {})
    file = File.join(@emails_dir, "#{name}.inky")
    raise ArgumentError, "There is no email named '#{name}'." unless File.file?(file)

    build(File.read(file), data)
  end

  # An email whose body is a string, such as text from your database.
  def render_body(body, title:, data: {})
    layout = %(<layout src="../layouts/default.html" title="#{CGI.escapeHTML(title)}">)

    build("#{layout}\n#{body}", data)
  end

  private

  def build(source, data)
    result = Inky.build(
      source,
      base_path: @emails_dir,
      data: data || {},
      variables: @variables,
      plain_text: true,
    )

    result.warnings.each { |warning| warn "Inky: #{warning}" }

    result
  end
end
