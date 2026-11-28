# frozen_string_literal: true

require 'spec_helper'

describe 'gtm_tool_finder::search' do
  it 'returns directory entries for a query (live API)' do
    result = subject.execute('apollo', 'tool', 3)
    expect(result.map { |e| e['name'] }).to include(a_string_matching(/Apollo/))
    expect(result).to all(include('url' => start_with('https://www.onegtmlab.dev/')))
  end

  it { is_expected.to run.with_params('zzzzqqqq-no-such-tool').and_return([]) }
  it { is_expected.to run.with_params('x', 'nope').and_raise_error(ArgumentError) }
end

describe 'gtm_tool_finder::entry' do
  it 'returns one entry by id (live API)' do
    expect(subject.execute('apollo-io')).to include('id' => 'apollo-io', 'kind' => 'tool')
  end

  it { is_expected.to run.with_params('no-such-id-xyz').and_raise_error(Puppet::ParseError, /HTTP 404/) }
end
