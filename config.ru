#!/usr/bin/ruby
require 'rubygems'
require 'gollum/app'

gollum_path = '/Users/zhuangyongyao/writing/andyzhuangyy.github.com.wiki/'

disable :run

configure :development, :staging, :production do
 set :raise_errors, true
 set :show_exceptions, true
 set :dump_errors, true
 set :clean_trace, true
end

$path = gollum_path
Precious::App.set(:gollum_path, gollum_path)
Precious::App.set(:wiki_options, {})
run Precious::App
