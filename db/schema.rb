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

ActiveRecord::Schema[8.1].define(version: 2025_12_01_130000) do
  create_table "active_storage_attachments", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "commandes", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "details", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "phone", null: false
    t.datetime "pickup_at", null: false
    t.string "status", default: "pending", null: false
    t.decimal "total", precision: 8, scale: 2
    t.datetime "updated_at", null: false
    t.index ["pickup_at"], name: "index_commandes_on_pickup_at"
    t.index ["status"], name: "index_commandes_on_status"
  end

  create_table "menus", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.boolean "available", default: true, null: false
    t.date "available_on", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image_alt"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["available"], name: "index_menus_on_available"
    t.index ["available_on"], name: "index_menus_on_available_on"
  end

  create_table "offre_speciales", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "eco_tag"
    t.date "ends_on"
    t.decimal "price", precision: 8, scale: 2, null: false
    t.date "starts_on"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_offre_speciales_on_active"
    t.index ["ends_on"], name: "index_offre_speciales_on_ends_on"
    t.index ["starts_on"], name: "index_offre_speciales_on_starts_on"
  end

  create_table "reservations", charset: "utf8mb4", collation: "utf8mb4_uca1400_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.text "notes"
    t.integer "party_size", default: 2, null: false
    t.string "phone", null: false
    t.datetime "reserved_at", null: false
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.index ["email", "reserved_at"], name: "index_reservations_on_email_and_reserved_at", unique: true
    t.index ["reserved_at"], name: "index_reservations_on_reserved_at"
    t.index ["status"], name: "index_reservations_on_status"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
end
