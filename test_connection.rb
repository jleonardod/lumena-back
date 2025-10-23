require 'mysql2'

client = Mysql2::Client.new(
  host: 'test-db.cuxyckg6s2ei.us-east-1.rds.amazonaws.com',
  username: 'admin',
  password: 'Lupe241020',
  database: 'lumena',
  port: 3306,
  sslca: 'C:/certs/rds-global-bundle.pem',
  sslverify: true
)

puts "Connection exitosa"
