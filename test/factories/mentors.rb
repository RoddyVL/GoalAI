FactoryBot.define do
  factory :mentor do
    full_name {"#{Faker::Name.first_name} #{Faker::Name.last_name}"}
    philosophy { Faker::Lorem.paragraphs(number: 3).join }
    principle { Faker::Lorem.paragraphs(number: 5).join }
    goal
  end
end
