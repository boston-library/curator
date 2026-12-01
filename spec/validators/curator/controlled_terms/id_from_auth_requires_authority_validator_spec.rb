# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Curator::ControlledTerms::IdFromAuthRequiresAuthorityValidator, type: :validator do
  subject { described_class }

  it { is_expected.to be <= ActiveModel::Validator }

  it { is_expected.to respond_to(:new) }

  describe 'instance' do
    subject(:validator_instance) { described_class.new }

    it { is_expected.to respond_to(:validate).with(1).argument }

    context 'when no id_from_auth' do
      subject! { validator_instance.validate(record) }

      let!(:authority) { find_authority_by_code('naf') }
      let!(:record) { create(:curator_controlled_terms_subject, authority: authority, term_data: { label: 'Foo' }) }

      it { is_expected.to be(nil) }
    end

    context 'when validation failure' do
      subject!(:record) { build(:curator_controlled_terms_name, authority: authority, term_data: { id_from_auth: 'foobar', label: 'FooBar' }) }

      let!(:authority) { nil }
      let!(:expected_error_message) { "Authority can't be blank if id_from_auth(#{record.id_from_auth}) is present for #{record.class}!" }

      before(:each) do
        validator_instance.validate(record)
      end

      it 'is expected to contain errors' do
        expect(record.errors).to have_key(:id_from_auth)
        expect(record.errors.full_messages).to include(expected_error_message)
      end
    end

    context 'when validation success' do
      subject!(:record) { build(:curator_controlled_terms_name, authority: authority, term_data: { id_from_auth: 'foobar', label: 'FooBar' }) }

      let!(:authority) { find_authority_by_code('naf') }

      before(:each) do
        validator_instance.validate(record)
      end

      it { is_expected.to be_valid }

      it 'is expected not to contain errors' do
        expect(record.errors.full_messages).to be_empty
      end
    end
  end
end