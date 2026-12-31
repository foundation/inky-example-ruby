# frozen_string_literal: true

# Shared bootstrap for every example's run.rb.
#
# Loads the `inky-email` gem through Bundler and provides inky_example(),
# a tiny helper that gives each example a clean output directory under
# dist/.
#
# The gem is the published one (see the Gemfile). It does not include the
# Inky engine, libinky: the README has the one command that downloads it
# into the gem's lib folder.
#
# For Inky's own developers: INKY_PATH names a local Inky checkout, for
# example INKY_PATH=../inky. A relative path starts at the root of this
# repo. The suite then loads bindings/ruby/lib/inky.rb from that checkout
# and not from the installed gem. That file finds the engine in the
# checkout's target/release folder by itself. The scripts that an example
# starts get the same variable, so they load the same file.

require "bundler/setup"

if ENV["INKY_PATH"]
  inky_lib = File.join(File.expand_path(ENV["INKY_PATH"], __dir__), "bindings", "ruby", "lib")
  abort "INKY_PATH: there is no #{File.join(inky_lib, 'inky.rb')}" unless File.file?(File.join(inky_lib, "inky.rb"))

  $LOAD_PATH.unshift(inky_lib)
end

require "inky"
require "fileutils"
require "json"

DIST_ROOT = File.expand_path("dist", __dir__)

# Return the dist output directory for an example, creating it if needed.
#
# Every run.rb starts with:
#   require_relative "../../bootstrap"
#   dist = inky_example("01-quickstart")
def inky_example(name)
  dir = File.join(DIST_ROOT, name)
  FileUtils.mkdir_p(dir)
  dir
end
