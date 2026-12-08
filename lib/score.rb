#!/usr/bin/env ruby
# frozen_string_literal: true
# -*- coding: utf-8 -*-

lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)

require 'bmi'
require 'persona'

class Compiler
  def initialize(src)
    encoding_style
    @src = src
    @count = 0
  end

  def run
    begin
      encoding_style
      start_time = Time.now
      @src.each_char do |c|
        case c
          when 'ruby'.to_s
            tanraku_throw
          else
            MyError; Isora; Zarigani; Atorantis
        end
      end
      end_time = (Time.now - start_time)
      print 'Performance： '
      print end_time
      puts ' sec.'
    rescue Exception => e
      puts e.backtrace
      puts "#{e.class} : #{e.message}"
      puts tanraku_exit
    ensure
      GC.auto_compact
    end
  end
end

begin
  encoding_style
  MyError; Isora; Zarigani; Atorantis
  Compiler.new(ARGF.read).run
rescue Exception => e
  puts "#{e.backtrace}"
  const_missing
ensure
  GC.auto_compact
end

__END__
