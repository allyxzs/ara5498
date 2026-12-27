# Command-line demo for ARA 5498 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5498"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5498.summary(lang)
puts Ara5498.privacy_note(lang)
puts
puts "== Ideas =="
Ara5498::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5498.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5498.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5498.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5498::Task.new("venue", true), Ara5498::Task.new("cake")]
guests = [Ara5498::Guest.new("Ana", 1, true), Ara5498::Guest.new("Bob", 1)]
moments = [Ara5498::Moment.new("19:00", "arrival"), Ara5498::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5498.tasks_done(tasks)}/#{tasks.size} (#{Ara5498.progress(Ara5498.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5498.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5498.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5498.budget_share(195.5, guests.size)}"
puts Ara5498.retrospective(moments, lang)
puts Ara5498.welcome("Allyson", lang)
