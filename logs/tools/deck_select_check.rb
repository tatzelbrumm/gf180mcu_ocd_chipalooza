# prints the deck ids each -rd decks=<spec> selects (no DRC run); $specs = ';'-separated specs (h-harness)
D = '/var/tmp/run7/pdk_overlay/gf180mcuD/libs.tech/klayout/tech/drc'
require "#{D}/rule_framework"; require "#{D}/generic_layers"; require "#{D}/options"
Object.const_set(:GF180_DRC_REGISTRY, RuleFramework::Registry.new)
Dir[File.join(D, 'rule_decks', '*.rb')].each { |p| load p }
puts "ALL #{GF180_DRC_REGISTRY.all.map(&:id).join(' ')}"
$specs.split(';').each do |s|
  ids = GF180DRC::Options.send(:resolve_decks, s, GF180_DRC_REGISTRY).map(&:id) rescue (puts "ERR #{s}: #{$!}"; next)
  puts "#{s} => #{ids.join(' ')}"
end
