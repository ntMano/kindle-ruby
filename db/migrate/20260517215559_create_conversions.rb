class CreateConversions < ActiveRecord::Migration[8.1]
  def change
    create_table :conversions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :status, null: false, default: "uploaded"
      t.string :original_filename
      t.string :converted_filename
      t.text :error_message

      t.timestamps
    end
  end
end
