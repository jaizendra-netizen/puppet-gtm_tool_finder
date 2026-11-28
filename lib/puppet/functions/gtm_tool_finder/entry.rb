# frozen_string_literal: true

require_relative '../../../puppet_x/onegtmlab/gtm_tool_finder'

# @summary Fetch one entry of the OneGTMLab GTM tool directory by id.
#
# @example
#   $attio = gtm_tool_finder::entry('attio')
#   notice($attio['url'])
Puppet::Functions.create_function(:'gtm_tool_finder::entry') do
  # @param id The entry id, for example apollo-io or apollo-vs-attio.
  # @return [Hash]
  dispatch :entry do
    param 'String[1]', :id
    return_type 'Hash'
  end

  def entry(id)
    PuppetX::Onegtmlab::GtmToolFinder.entry(id)
  rescue PuppetX::Onegtmlab::GtmToolFinder::Error, SocketError, Timeout::Error => e
    raise Puppet::ParseError, "gtm_tool_finder::entry failed: #{e.message}"
  end
end
