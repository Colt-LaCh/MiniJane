class AddUserToPractitioners < ActiveRecord::Migration[7.1]
  def change
    add_reference :practitioners, :user, foreign_key: true # no null: false
  end
end