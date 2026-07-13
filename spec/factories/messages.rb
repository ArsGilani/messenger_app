FactoryBot.define do
  factory :message do
    sender { nil }
    receiver { nil }
    content { "MyText" }
    read { false }
  end
end
