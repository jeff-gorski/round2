class CreateLikes < ActiveRecord::Migration[8.1]
  def change
    create_table :likes do |t|
      t.integer :post_id
      t.string :user_name

      t.timestamps
    end
  end
end
