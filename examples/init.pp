# Print the OneGTMLab directory page for every Apollo comparison.
$hits = gtm_tool_finder::search('apollo', 'comparison', 10)
$hits.each |$e| {
  notice("${e['name']}: ${e['url']}")
}
