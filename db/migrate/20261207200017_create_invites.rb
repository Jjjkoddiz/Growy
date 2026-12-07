class CreateInvites < ActiveRecord::Migration[8.1]
  def change
    create_table :invites do |t|
      t.integer :inviter_id
      t.integer :invitee_id
      t.string :email
      t.text :token

      t.timestamps
    end

    add_index :invites, :token, unique: true
  end
end
