# encoding: utf-8
require 'acceptance_helper'

describe 'On the page /custom_ordering with custom_ordering in controler with Strings WiceGrid', type: :request, js: true do
  before :each do
    visit '/custom_ordering'
  end

  context 'when "statuses.name" => "length( ? )"' do
    it 'sorts by the length of the word' do
      within 'div#grid.wice-grid-container table.wice-grid tbody tr:first-child td.sorted' do
        expect(page).to have_content('New')
      end

      within 'div#grid.wice-grid-container table.wice-grid thead' do
        click_on 'Status Name'
      end

      within 'div#grid.wice-grid-container table.wice-grid tbody tr:first-child td.sorted' do
        expect(page).to have_content('Duplicate')
      end
    end
  end

  context 'when "statuses.name" => "statuses.position"' do
    it 'sorts by the position of the status' do
      within 'div#g2.wice-grid-container table.wice-grid tbody tr:first-child td.sorted' do
        expect(page).to have_content('New')
      end

      within 'div#g2.wice-grid-container table.wice-grid thead' do
        click_on 'Status Name'
      end

      within 'div#g2.wice-grid-container table.wice-grid tbody tr:first-child td.sorted' do
        expect(page).to have_content('Verified')
      end
    end
  end

  context 'when the order parameter contains an unknown column' do
    it 'ignores the invalid order and renders the grid' do
      visit '/custom_ordering?grid%5Border%5D=Jw%3D%3D&grid%5Border_direction%5D=asc'

      expect(page).to have_css('div#grid.wice-grid-container table.wice-grid')
    end
  end

  context 'when the order parameter is numeric' do
    it 'ignores the invalid order and renders the grid' do
      visit '/custom_ordering?grid%5Border%5D=814240374&grid%5Border_direction%5D=asc'

      expect(page).to have_css('div#grid.wice-grid-container table.wice-grid')
    end
  end
end
