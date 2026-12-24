# Command-line demo for ARA 4024 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4024"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4024.summary(lang)
puts Ara4024.privacy_note(lang)
puts
puts "== Ideas =="
Ara4024::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4024.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4024.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4024.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4024::Task.new("venue", true), Ara4024::Task.new("cake")]
guests = [Ara4024::Guest.new("Ana", 1, true), Ara4024::Guest.new("Bob", 1)]
moments = [Ara4024::Moment.new("19:00", "arrival"), Ara4024::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4024.tasks_done(tasks)}/#{tasks.size} (#{Ara4024.progress(Ara4024.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4024.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4024.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4024.budget_share(195.5, guests.size)}"
puts Ara4024.retrospective(moments, lang)
puts Ara4024.welcome("Allyson", lang)
