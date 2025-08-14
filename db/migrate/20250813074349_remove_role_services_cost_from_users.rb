class RemoveRoleServicesCostFromUsers < ActiveRecord::Migration[8.0]
  def change
    remove_column :users, :role, :string
    remove_column :users, :services, :string
    remove_column :users, :cost, :decimal
  end
end
