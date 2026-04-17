evaluator = User.find_or_create_by!(email: 'evaluador@football.com') do |user|
  user.name = 'Evaluador'
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.registration_date = Time.current
end
