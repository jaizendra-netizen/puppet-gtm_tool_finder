# frozen_string_literal: true

require_relative '../../../puppet_x/onegtmlab/gtm_tool_finder'

# @summary Search the OneGTMLab GTM tool directory (free API, no key).
#
# Returns an Array of Hashes with the keys id, name, kind, category, url and description.
#
# @example Find enrichment tools
#   $tools = gtm_tool_finder::search('enrichment', 'tool', 5)
#   $names = $tools.map |$t| { $t['name'] }
Puppet::Functions.create_function(:'gtm_tool_finder::search') do
  # @param query Search words; an empty string lists entries.
  # @param kind Optional: tool, category, comparison or glossary.
  # @param limit Optional: number of results, 1 to 100 (default 10).
  # @return [Array[Hash]]
  dispatch :search do
    param 'String', :query
    optional_param 'Optional[Enum["tool","category","comparison","glossary"]]', :kind
    optional_param 'Integer[1,100]', :limit
    return_type 'Array[Hash]'
  end

  def search(query, kind = nil, limit = 10)
    PuppetX::Onegtmlab::GtmToolFinder.search(query, kind, limit)
  rescue PuppetX::Onegtmlab::GtmToolFinder::Error, SocketError, Timeout::Error => e
    raise Puppet::ParseError, "gtm_tool_finder::search failed: #{e.message}"
  end
end
