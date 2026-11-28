# frozen_string_literal: true

require 'spec_helper'
require 'puppet_x/onegtmlab/gtm_tool_finder'

RSpec.describe PuppetX::Onegtmlab::GtmToolFinder do
  it 'finds Apollo (live API)' do
    entries = described_class.search('apollo', 'tool', 3)
    expect(entries.map { |e| e['name'] }).to include(a_string_matching(/Apollo/))
    expect(entries).to all(include('url' => start_with('https://www.onegtmlab.dev/')))
  end

  it 'clamps the limit to 1..100' do
    expect(described_class).to receive(:get).with('/tools', hash_including(limit: 100), anything).and_return('data' => [])
    described_class.search('x', nil, 5000)
  end

  it 'rejects an unknown kind' do
    expect { described_class.search('x', 'nope') }.to raise_error(described_class::Error, /unknown kind/)
  end

  it 'raises HTTP 404 for an unknown id' do
    expect { described_class.entry('no-such-id-xyz') }.to raise_error(described_class::Error, /HTTP 404/)
  end
end
