# Command-line demo for ARA 5251 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5251"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5251.summary(lang)
puts Ara5251.privacy_note(lang)
puts
puts "== Ideas =="
Ara5251::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5251.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5251.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5251.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5251::Task.new("venue", true), Ara5251::Task.new("cake")]
guests = [Ara5251::Guest.new("Ana", 1, true), Ara5251::Guest.new("Bob", 1)]
moments = [Ara5251::Moment.new("19:00", "arrival"), Ara5251::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5251.tasks_done(tasks)}/#{tasks.size} (#{Ara5251.progress(Ara5251.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5251.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5251.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5251.budget_share(195.5, guests.size)}"
puts Ara5251.retrospective(moments, lang)
puts Ara5251.welcome("Allyson", lang)
