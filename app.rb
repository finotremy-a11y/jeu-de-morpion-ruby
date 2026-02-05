require 'bundler'
Bundler.require

$LOAD_PATH.unshift File.expand_path("lib", __dir__)

require "application"
require "game"
require "player"
require "board"
require "board_case"
require "show"

Application.new.perform