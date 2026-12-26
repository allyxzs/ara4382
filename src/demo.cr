# Command-line demo for ARA 4382 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4382"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4382.summary(lang)
puts Ara4382.privacy_note(lang)
puts
puts "== Ideas =="
Ara4382::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4382.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4382.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4382.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4382::Task.new("venue", true), Ara4382::Task.new("cake")]
guests = [Ara4382::Guest.new("Ana", 1, true), Ara4382::Guest.new("Bob", 1)]
moments = [Ara4382::Moment.new("19:00", "arrival"), Ara4382::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4382.tasks_done(tasks)}/#{tasks.size} (#{Ara4382.progress(Ara4382.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4382.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4382.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4382.budget_share(195.5, guests.size)}"
puts Ara4382.retrospective(moments, lang)
puts Ara4382.welcome("Allyson", lang)
