# Create sample departments
sales = Department.find_or_create_by!(code: 'SALES') { |d| d.name = 'Sales' }
engineering = Department.find_or_create_by!(code: 'ENG') { |d| d.name = 'Engineering' }
hr = Department.find_or_create_by!(code: 'HR') { |d| d.name = 'Human Resources' }

# Create admin user
admin = User.find_or_create_by!(email: 'admin@acme.io') do |u|
  u.name = 'Admin User'
  u.password = 'Secret123'
  u.password_confirmation = 'Secret123'
  u.role = 'admin'
  u.department = hr
  u.active = true
  u.time_zone = 'America/Bogota'
end

# Create manager user
manager = User.find_or_create_by!(email: 'manager@acme.io') do |u|
  u.name = 'Manager User'
  u.password = 'Secret123'
  u.password_confirmation = 'Secret123'
  u.role = 'manager'
  u.department = sales
  u.manager = admin
  u.active = true
  u.time_zone = 'America/Bogota'
end

# Create employee user
employee = User.find_or_create_by!(email: 'employee@acme.io') do |u|
  u.name = 'Employee User'
  u.password = 'Secret123'
  u.password_confirmation = 'Secret123'
  u.role = 'employee'
  u.department = sales
  u.manager = manager
  u.active = true
  u.time_zone = 'America/Bogota'
end

# Create TimeOffTypes
vacation = TimeOffType.find_or_create_by!(key: 'vacation') do |t|
  t.name = 'Vacation'
  t.paid = true
  t.requires_approval = true
end

sick = TimeOffType.find_or_create_by!(key: 'sick') do |t|
  t.name = 'Sick Leave'
  t.paid = true
  t.requires_approval = true
end

unpaid = TimeOffType.find_or_create_by!(key: 'unpaid') do |t|
  t.name = 'Unpaid Leave'
  t.paid = false
  t.requires_approval = true
end

personal = TimeOffType.find_or_create_by!(key: 'personal') do |t|
  t.name = 'Personal Leave'
  t.paid = false
  t.requires_approval = false
end

# Create TimeOffPolicies
TimeOffPolicy.create!(
  time_off_type: vacation,
  yearly_allowance_days: 15.0,
  accrual_period: 'monthly',
  accrual_rate_per_period: 1.25,
  allow_negative_balance: false,
  effective_from: Date.current.beginning_of_year
)

TimeOffPolicy.create!(
  time_off_type: sick,
  yearly_allowance_days: 5.0,
  accrual_period: 'yearly',
  accrual_rate_per_period: 5.0,
  allow_negative_balance: false,
  effective_from: Date.current.beginning_of_year
)

TimeOffPolicy.create!(
  time_off_type: unpaid,
  yearly_allowance_days: 0.0,
  accrual_period: 'none',
  accrual_rate_per_period: 0.0,
  allow_negative_balance: true,
  effective_from: Date.current.beginning_of_year
)

# Create Leave Balances for current year
current_year_start = Date.current.beginning_of_year
current_year_end = Date.current.end_of_year

[ admin, manager, employee ].each do |user|
  [ vacation, sick ].each do |type|
    LeaveBalance.create!(
      user: user,
      time_off_type: type,
      period_start: current_year_start,
      period_end: current_year_end,
      opening_balance: type == vacation ? 15.0 : 5.0,
      accrued: 0.0,
      used: 0.0,
      remaining: type == vacation ? 15.0 : 5.0
    )
  end
end

# Create some Colombian holidays for 2025
holidays_2025 = [
  { date: Date.new(2025, 1, 1), name: 'Año Nuevo' },
  { date: Date.new(2025, 1, 6), name: 'Reyes Magos' },
  { date: Date.new(2025, 3, 24), name: 'Día de San José' },
  { date: Date.new(2025, 4, 10), name: 'Jueves Santo' },
  { date: Date.new(2025, 4, 11), name: 'Viernes Santo' },
  { date: Date.new(2025, 5, 1), name: 'Día del Trabajo' },
  { date: Date.new(2025, 5, 12), name: 'Día de la Ascensión' },
  { date: Date.new(2025, 6, 2), name: 'Corpus Christi' },
  { date: Date.new(2025, 6, 23), name: 'Sagrado Corazón' },
  { date: Date.new(2025, 6, 30), name: 'San Pedro y San Pablo' },
  { date: Date.new(2025, 7, 20), name: 'Día de la Independencia' },
  { date: Date.new(2025, 8, 7), name: 'Batalla de Boyacá' },
  { date: Date.new(2025, 8, 18), name: 'Asunción de la Virgen' },
  { date: Date.new(2025, 10, 13), name: 'Día de la Raza' },
  { date: Date.new(2025, 11, 3), name: 'Día de Todos los Santos' },
  { date: Date.new(2025, 11, 17), name: 'Independencia de Cartagena' },
  { date: Date.new(2025, 12, 8), name: 'Día de la Inmaculada Concepción' },
  { date: Date.new(2025, 12, 25), name: 'Navidad' }
]

holidays_2025.each do |holiday|
  Holiday.create!(
    date: holiday[:date],
    name: holiday[:name],
    country_code: 'CO'
  )
end

puts "✅ Seeds created successfully!"
puts "👤 Admin: admin@acme.io / Secret123"
puts "👨‍💼 Manager: manager@acme.io / Secret123"
puts "👨‍💻 Employee: employee@acme.io / Secret123"
puts ""
puts "📊 Created:"
puts "  - 3 Departments"
puts "  - 4 TimeOffTypes (vacation, sick, unpaid, personal)"
puts "  - 3 TimeOffPolicies"
puts "  - 6 LeaveBalances (2 per user)"
puts "  - 18 Colombian holidays for 2025"
