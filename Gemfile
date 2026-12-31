source "https://rubygems.org"

# Inky's Ruby gem. Inky 2 is in beta, so the version needs ".beta".
# The gem does not include the Inky engine (libinky). The README has the
# one command that downloads it into the gem.
gem "inky-email", "~> 2.0.beta"

# The gem calls the engine through Fiddle. From Ruby 4.0, Fiddle is a gem
# that Bundler loads only when the Gemfile names it.
gem "fiddle"

# Template engine for example 10 (twig-cms). Twig has no Ruby port; Liquid
# is the pragmatic Jinja-family substitute available in the Ruby ecosystem
# — see examples/10-twig-cms/emails/newsletter.inky.liquid's header comment
# for the full substitution rationale and syntax differences from Twig.
gem "liquid", "~> 5.5"

# Liquid loads base64 and does not name it as a dependency. From Ruby 3.4,
# base64 is a gem that Bundler loads only when the Gemfile names it.
gem "base64"

# gem "mail"  # uncomment for sending (see send.rb)
