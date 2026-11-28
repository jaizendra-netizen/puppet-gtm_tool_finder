# frozen_string_literal: true

require 'json'
require 'net/http'
require 'uri'

module PuppetX
  module Onegtmlab
    # Minimal client for the free, read-only GTM Tool Finder API (the OneGTMLab GTM tool directory).
    module GtmToolFinder
      API = 'https://gtm-tool-finder-api.jaizendra.workers.dev'
      KINDS = %w[tool category comparison glossary].freeze

      class Error < StandardError; end

      def self.get(path, params = {}, base = API)
        uri = URI(base.chomp('/') + path)
        query = params.reject { |_k, v| v.nil? || v.to_s.empty? }
        uri.query = URI.encode_www_form(query) unless query.empty?
        res = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == 'https', open_timeout: 10, read_timeout: 20) do |http|
          http.get(uri.request_uri, 'Accept' => 'application/json', 'User-Agent' => 'puppet-gtm_tool_finder/1.0')
        end
        raise Error, "HTTP #{res.code} for #{uri}" unless res.is_a?(Net::HTTPSuccess)
        JSON.parse(res.body)
      end

      # Returns the matching directory entries (an Array of Hashes).
      def self.search(query = '', kind = nil, limit = 10, base = API)
        raise Error, "unknown kind '#{kind}'" if kind && !KINDS.include?(kind)
        limit = [[limit.to_i, 1].max, 100].min
        get('/tools', { q: query, kind: kind, limit: limit }, base).fetch('data', [])
      end

      # Returns one entry (a Hash) by id; raises Error "HTTP 404 ..." for an unknown id.
      def self.entry(id, base = API)
        get("/tools/#{URI.encode_www_form_component(id)}", {}, base)
      end
    end
  end
end
