# encoding: UTF-8
lib = File.expand_path('../lib/', __FILE__)
$LOAD_PATH.unshift lib unless $LOAD_PATH.include?(lib)

require 'spree_direct_debit/version'

Gem::Specification.new do |s|
  s.platform    = Gem::Platform::RUBY
  s.name        = 'spree_direct_debit'
  s.version     = SpreeDirectDebit::VERSION
  s.summary     = "Spree extension adding Direct Debit as a B2B payment method, where payments are processed externally via the banking system."
  s.required_ruby_version = '>= 3.0'

  s.author    = 'be agile Co., Ltd.'
  s.email     = 'develop@be-agile.jp'
  s.homepage  = 'https://github.com/be-agile/spree_direct_debit'
  s.licenses  = ['AGPL-3.0-or-later']

  s.files       = `git ls-files`.split("\n")
  s.require_path = 'lib'
  s.requirements << 'none'

  s.add_dependency 'spree', '= 5.3.6'
  s.add_dependency 'spree_admin', '= 5.3.6'
  s.add_dependency 'spree_storefront', '= 5.3.6'
  # lib/spree_direct_debit.rb が require する。SpreeExtension::Migration は使わないため版は固定しない
  s.add_dependency 'spree_extension'
  s.add_dependency 'spree_i18n', '>= 5.3.0'
end
