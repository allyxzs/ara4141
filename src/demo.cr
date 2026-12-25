# Command-line demo for ARA 4141 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4141"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4141.summary(lang)
puts Ara4141.privacy_note(lang)
puts
puts "== Ideas =="
Ara4141::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4141.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4141.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4141.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4141::Task.new("venue", true), Ara4141::Task.new("cake")]
guests = [Ara4141::Guest.new("Ana", 1, true), Ara4141::Guest.new("Bob", 1)]
moments = [Ara4141::Moment.new("19:00", "arrival"), Ara4141::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4141.tasks_done(tasks)}/#{tasks.size} (#{Ara4141.progress(Ara4141.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4141.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4141.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4141.budget_share(195.5, guests.size)}"
puts Ara4141.retrospective(moments, lang)
puts Ara4141.welcome("Allyson", lang)
