class AddBioToPractitioners < ActiveRecord::Migration[8.0]
  def change
    add_column :practitioners, :bio, :text
  end
end
