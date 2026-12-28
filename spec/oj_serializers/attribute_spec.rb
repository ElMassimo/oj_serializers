# frozen_string_literal: true

require 'spec_helper'
require 'support/models/song'

class NamedSongSerializer < Oj::Serializer
  attribute :name
  attribute :composer

  def composer
    @object.composer.upcase
  end
end

RSpec.describe NamedSongSerializer do
  let(:song) { Song.new(name: 'Oye Como Va', composer: 'Tito Puente') }
  let(:expected) { { name: 'Oye Como Va', composer: 'TITO PUENTE' } }

  it 'reads missing serializer methods from the object when rendering a hash' do
    expect(described_class.one_as_hash(song)).to eq(expected)
  end

  it 'prefers methods defined after the attribute when writing JSON' do
    expect_parsed_json(described_class.one_as_json(song).to_s).to eq(expected)
  end
end
