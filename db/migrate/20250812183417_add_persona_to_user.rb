class AddPersonaToUser < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :persona, :integer, null: false
  end
end
