# db/migrate/XXXXXXXXXXXXXX_create_batches.rb
class CreateBatches < ActiveRecord::Migration[7.2]
  def change
    create_table :batches do |t|
      t.string :name
      t.date :start_date
      t.date :end_date
      t.references :course, null: false, foreign_key: true

      t.timestamps
    end
  end
end
