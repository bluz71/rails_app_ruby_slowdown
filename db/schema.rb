# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_10_26_031346) do
  create_table "albums", force: :cascade do |t|
    t.integer "artist_id", null: false
    t.text "cover_data"
    t.datetime "created_at", null: false
    t.integer "duration", default: 0, null: false
    t.string "title"
    t.integer "tracks_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["artist_id"], name: "index_albums_on_artist_id"
    t.index ["duration"], name: "index_albums_on_duration"
    t.index ["title", "artist_id"], name: "index_albums_on_title_and_artist_id", unique: true
  end

  create_table "artists", force: :cascade do |t|
    t.integer "albums_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
    t.string "website"
    t.string "wikipedia"
    t.index ["description"], name: "index_artists_on_description"
    t.index ["name"], name: "index_artists_on_name", unique: true
  end

  add_foreign_key "albums", "artists"
end
