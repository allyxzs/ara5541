# Command-line demo for ARA 5541 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5541"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5541.summary(lang)
puts Ara5541.privacy_note(lang)
puts
puts "== Ideas =="
Ara5541::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5541.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5541.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5541.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5541::Task.new("venue", true), Ara5541::Task.new("cake")]
guests = [Ara5541::Guest.new("Ana", 1, true), Ara5541::Guest.new("Bob", 1)]
moments = [Ara5541::Moment.new("19:00", "arrival"), Ara5541::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5541.tasks_done(tasks)}/#{tasks.size} (#{Ara5541.progress(Ara5541.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5541.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5541.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5541.budget_share(195.5, guests.size)}"
puts Ara5541.retrospective(moments, lang)
puts Ara5541.welcome("Allyson", lang)
