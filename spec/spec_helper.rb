# frozen_string_literal: true

require 'fileutils'
require 'rspec-puppet'

root = File.expand_path('..', __dir__)
modules = File.join(root, 'spec', 'fixtures', 'modules')
FileUtils.mkdir_p(modules)
link = File.join(modules, 'gtm_tool_finder')
File.symlink(root, link) unless File.exist?(link)

RSpec.configure do |c|
  c.module_path = modules
end
$LOAD_PATH.unshift(File.join(root, 'lib'))
