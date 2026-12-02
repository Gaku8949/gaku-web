class CreateProfiles < ActiveRecord::Migration[7.2]
  def change
    create_table :profiles do |t|
      t.string :name
      t.string :role
      t.text :bio
      t.string :skills

      t.timestamps
    end
  end
end
