# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AddressValidator, '.normalize' do
  include_context 'with sample shipment address'

  it 'strips extra whitespace and marks status as a Symbol' do
    expect(described_class.normalize(raw_hash: raw_address)).to eq(
      street: 'Av. Reforma 222', postal_code: '06600', status: :verified
    )
  end

  it 'raises InvalidAddressError when postal code fails Regexp match' do
    expect { described_class.normalize(raw_hash: { street: 'Main St', postal_code: 'ABC' }) }
      .to raise_error(AddressValidator::InvalidAddressError)
  end
end
