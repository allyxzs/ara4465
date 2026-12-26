# Command-line demo for ARA 4465 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4465"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4465.summary(lang)
puts Ara4465.privacy_note(lang)
puts
puts "== Ideas =="
Ara4465::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4465.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4465.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4465.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4465::Task.new("venue", true), Ara4465::Task.new("cake")]
guests = [Ara4465::Guest.new("Ana", 1, true), Ara4465::Guest.new("Bob", 1)]
moments = [Ara4465::Moment.new("19:00", "arrival"), Ara4465::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4465.tasks_done(tasks)}/#{tasks.size} (#{Ara4465.progress(Ara4465.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4465.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4465.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4465.budget_share(195.5, guests.size)}"
puts Ara4465.retrospective(moments, lang)
puts Ara4465.welcome("Allyson", lang)
