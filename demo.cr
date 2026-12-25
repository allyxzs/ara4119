# Command-line demo for ARA 4119 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4119"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4119.summary(lang)
puts Ara4119.privacy_note(lang)
puts
puts "== Ideas =="
Ara4119::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4119.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4119.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4119.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4119::Task.new("venue", true), Ara4119::Task.new("cake")]
guests = [Ara4119::Guest.new("Ana", 1, true), Ara4119::Guest.new("Bob", 1)]
moments = [Ara4119::Moment.new("19:00", "arrival"), Ara4119::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4119.tasks_done(tasks)}/#{tasks.size} (#{Ara4119.progress(Ara4119.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4119.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4119.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4119.budget_share(195.5, guests.size)}"
puts Ara4119.retrospective(moments, lang)
puts Ara4119.welcome("Allyson", lang)
