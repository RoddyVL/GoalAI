FactoryBot.define do
  factory :goal do
    title {Faker::Lorem.unique.word  }
    description {Faker::Lorem.paragraph(sentence_count: 4)}
    user
  end
end
