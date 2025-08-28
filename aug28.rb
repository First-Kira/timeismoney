# smart_salary_timer.rb

def parse_money(input)
  input = input.downcase.strip
  if input.include?("k")
    (input.gsub("k", "").to_f * 1000).to_i
  else
    input.to_i
  end
end

def parse_time(input)
  input = input.downcase.strip
  days = 0
  hours = 0

  if input.match?(/\d+d/)
    days = input.match(/(\d+)d/)[1].to_i
  end

  if input.match?(/(\d+)h/)
    hours = input.match(/(\d+)h/)[1].to_i
  end

  if input.include?("day") && !input.match?(/\d+d/)
    days = input.match(/(\d+)/)[1].to_i
  end

  total_hours = days * 24 + hours
  total_hours
end

def menu
  puts "Enter salary and time (examples: '30d and 3k', '3000 and 30days'):"
  print "> "
  gets.chomp
end

# --- Main program ---
input = menu

money_input, time_input = input.split("and").map(&:strip)

# Determine which is money vs time
if money_input.match?(/\d+k|\d+\z/)
  salary = parse_money(money_input)
  hours = parse_time(time_input)
else
  salary = parse_money(time_input)
  hours = parse_time(money_input)
end

if salary <= 0 || hours <= 0
  puts "Invalid input. Exiting."
  exit
end

hourly_rate = salary.to_f / hours
puts "Hourly rate: $#{hourly_rate.round(2)}/hr"
puts "Press Ctrl+C to stop."

start_time = Time.now
total_seconds = hours * 3600

begin
  loop do
    elapsed_seconds = Time.now - start_time
    remaining_seconds = [total_seconds - elapsed_seconds, 0].max

    elapsed_hours = elapsed_seconds / 3600.0
    earned = elapsed_hours * hourly_rate

    remaining_earnings = salary - earned

    output = "Time: #{elapsed_seconds.round}s | " \
             "Earned: $#{earned.round(2)} | " \
             "Remaining: #{(remaining_seconds / 60).to_i}m#{(remaining_seconds % 60).to_i}s | " \
             "Left to earn: $#{remaining_earnings.round(2)} of $#{salary}"

    print "\r#{output.ljust(120)}"
    $stdout.flush

    sleep 1
  end
rescue Interrupt
  puts "\nTimer stopped."
end

