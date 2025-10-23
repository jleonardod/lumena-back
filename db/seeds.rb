# roles
['admin', 'manager', 'staff'].each do |r|
  Role.find_or_create_by!(name: r)
end

# admin user (cambiar email/password)
admin_role = Role.find_by(name: 'admin')
User.create_with(password: 'password', password_confirmation: 'password', name: 'Admin').find_or_create_by!(email: 'admin@example.com', role: admin_role)
