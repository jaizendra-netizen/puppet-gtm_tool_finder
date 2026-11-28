# gtm_tool_finder

Two Puppet functions for the free, read-only
[GTM Tool Finder API](https://gtm-tool-finder-api.jaizendra.workers.dev), which serves the public
[OneGTMLab GTM tool directory](https://www.onegtmlab.dev/tool-directory): API reviews of sales and marketing tools,
head-to-head comparisons and plain-English glossary terms. No API key, no sign-up.

The functions run on the Puppet server while the catalog is compiled, so that machine needs outbound HTTPS to the API.

## Functions

### `gtm_tool_finder::search(String $query, Optional[String] $kind, Optional[Integer] $limit)`

Returns an `Array[Hash]` with the keys `id`, `name`, `kind`, `category`, `url` and `description`.
`kind` is `tool`, `category`, `comparison` or `glossary`; `limit` is 1 to 100 (default 10).

```puppet
$tools = gtm_tool_finder::search('enrichment', 'tool', 5)
$tools.each |$t| { notice("${t['name']}: ${t['url']}") }
```

### `gtm_tool_finder::entry(String $id)`

Returns one entry as a `Hash`; compilation fails with `HTTP 404` for an unknown id.

```puppet
$attio = gtm_tool_finder::entry('attio')
notice($attio['description'])
```

## Test

```bash
bundle exec rspec spec     # or: rspec spec (needs the puppet and rspec-puppet gems)
```

The tests call the live API, so they need an internet connection.

## API

`GET /tools?q=&kind=&category=&limit=&offset=`, `GET /tools/{id}`, `GET /categories`, `GET /openapi.json`.

Built by [OneGTMLab](https://www.onegtmlab.dev), a GTM engineering agency. MIT licensed.
