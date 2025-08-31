FactoryBot.define do
  factory :step do
    description { Faker::Lorem.sentences(number: 3).join }
    duration {  Faker::Number.between(from: 15, to: 45) }
    goal
  end
end
