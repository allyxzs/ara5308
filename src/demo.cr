# Command-line demo for ARA 5308 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5308"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5308.summary(lang)
puts Ara5308.privacy_note(lang)
puts
puts "== Ideas =="
Ara5308::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5308.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5308.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5308.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5308::Task.new("venue", true), Ara5308::Task.new("cake")]
guests = [Ara5308::Guest.new("Ana", 1, true), Ara5308::Guest.new("Bob", 1)]
moments = [Ara5308::Moment.new("19:00", "arrival"), Ara5308::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5308.tasks_done(tasks)}/#{tasks.size} (#{Ara5308.progress(Ara5308.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5308.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5308.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5308.budget_share(195.5, guests.size)}"
puts Ara5308.retrospective(moments, lang)
puts Ara5308.welcome("Allyson", lang)
