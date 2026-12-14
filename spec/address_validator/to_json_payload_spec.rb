# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AddressValidator, '.to_json_payload' do
  include_context 'with sample shipment address'

  it 'encodes normalized address fields into a JSON string' do
    parsed = JSON.parse(described_class.to_json_payload(raw_hash: raw_address))

    expect(parsed).to eq('street' => 'Av. Reforma 222', 'postal_code' => '06600', 'status' => 'verified')
  end
end
