# Command-line demo for ARA 5415 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5415"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5415.summary(lang)
puts Ara5415.privacy_note(lang)
puts
puts "== Ideas =="
Ara5415::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5415.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5415.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5415.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5415::Task.new("venue", true), Ara5415::Task.new("cake")]
guests = [Ara5415::Guest.new("Ana", 1, true), Ara5415::Guest.new("Bob", 1)]
moments = [Ara5415::Moment.new("19:00", "arrival"), Ara5415::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5415.tasks_done(tasks)}/#{tasks.size} (#{Ara5415.progress(Ara5415.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5415.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5415.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5415.budget_share(195.5, guests.size)}"
puts Ara5415.retrospective(moments, lang)
puts Ara5415.welcome("Allyson", lang)
