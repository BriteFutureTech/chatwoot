require 'rails_helper'

RSpec.describe DataImport::ContactManager do
  subject(:manager) { described_class.new(account) }

  let(:account) { create(:account) }

  describe '#build_contact' do
    context 'when params include a company value' do
      it 'stores the company under the company_name key in additional_attributes' do
        params = {
          name: 'Jane Doe',
          email: 'jane@example.com',
          company: 'Acme Corp'
        }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.additional_attributes['company_name']).to eq('Acme Corp')
      end

      it 'does not store the company under the legacy company key' do
        params = {
          name: 'Jane Doe',
          email: 'jane@example.com',
          company: 'Acme Corp'
        }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.additional_attributes['company']).to be_nil
      end

      it 'does not bleed company into custom_attributes' do
        params = {
          name: 'Jane Doe',
          email: 'jane@example.com',
          company: 'Acme Corp'
        }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.custom_attributes).not_to have_key('company')
      end
    end

    context 'when params include a city value' do
      it 'stores city under the city key in additional_attributes' do
        params = {
          name: 'Jane Doe',
          email: 'jane@example.com',
          city: 'Sydney'
        }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.additional_attributes['city']).to eq('Sydney')
      end

      it 'does not bleed city into custom_attributes' do
        params = {
          name: 'Jane Doe',
          email: 'jane@example.com',
          city: 'Sydney'
        }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.custom_attributes).not_to have_key('city')
      end
    end

    context 'when company param is absent' do
      it 'does not set company_name in additional_attributes' do
        params = { name: 'Jane Doe', email: 'jane@example.com' }.with_indifferent_access

        contact = manager.build_contact(params)

        expect(contact.additional_attributes['company_name']).to be_nil
      end
    end
  end
end
