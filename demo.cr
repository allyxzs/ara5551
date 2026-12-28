# Command-line demo for ARA 5551 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5551"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5551.summary(lang)
puts Ara5551.privacy_note(lang)
puts
puts "== Ideas =="
Ara5551::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5551.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5551.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5551.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5551::Task.new("venue", true), Ara5551::Task.new("cake")]
guests = [Ara5551::Guest.new("Ana", 1, true), Ara5551::Guest.new("Bob", 1)]
moments = [Ara5551::Moment.new("19:00", "arrival"), Ara5551::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5551.tasks_done(tasks)}/#{tasks.size} (#{Ara5551.progress(Ara5551.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5551.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5551.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5551.budget_share(195.5, guests.size)}"
puts Ara5551.retrospective(moments, lang)
puts Ara5551.welcome("Allyson", lang)
