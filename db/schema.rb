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

ActiveRecord::Schema[7.1].define(version: 2025_08_30_185325) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "fears", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.text "solution"
    t.integer "status"
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_fears_on_goal_id"
  end

  create_table "goals", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "mentors", force: :cascade do |t|
    t.string "full_name"
    t.text "philosophy"
    t.text "principle"
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_mentors_on_goal_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.date "start_time"
    t.datetime "end_time"
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_sessions_on_goal_id"
  end

  create_table "sessions_steps", force: :cascade do |t|
    t.bigint "session_id", null: false
    t.bigint "step_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["session_id"], name: "index_sessions_steps_on_session_id"
    t.index ["step_id"], name: "index_sessions_steps_on_step_id"
  end

  create_table "slots", force: :cascade do |t|
    t.integer "day_of_week"
    t.time "start_time"
    t.time "endtime"
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_slots_on_goal_id"
  end

  create_table "steps", force: :cascade do |t|
    t.string "description"
    t.integer "duration"
    t.boolean "completed", default: false
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_steps_on_goal_id"
  end

  create_table "trackings", force: :cascade do |t|
    t.date "date"
    t.text "result"
    t.text "obstacle"
    t.text "adjustment"
    t.bigint "goal_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_trackings_on_goal_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "fears", "goals"
  add_foreign_key "goals", "users"
  add_foreign_key "mentors", "goals"
  add_foreign_key "sessions", "goals"
  add_foreign_key "sessions_steps", "sessions"
  add_foreign_key "sessions_steps", "steps"
  add_foreign_key "slots", "goals"
  add_foreign_key "steps", "goals"
  add_foreign_key "trackings", "goals"
end
