# frozen_string_literal: true
require 'net/http'
require 'uri'
require_relative "google_analytics_grabber/version"

module GoogleAnalyticsGrabber
  class GA
    attr_accessor :url
    def url=(c)
      @url = c
    end
    def extract(return_ga: false)
      unless @url.match?("https://")
        @url = "https://#{@url}"
      end
      uri = URI(@url)
      r = Net::HTTP.get_response(uri).body
      ga = ""
      case r
      when /UA-\d{8}-\d/
        ga += r.match(/UA-\d{8}-\d/).to_s
      when /GTM-[A-Z0-9]{7}/
        ga += r.match(/GTM-[A-Z0-9]{7}/).to_s
      when /G-([0-9]+([A-Za-z]+[0-9]+)+)/
        ga += r.match(/G-([0-9]+([A-Za-z]+[0-9]+)+)/).to_s
      when /G-[A-Za-z0-9]+/
        ga += r.match(/G-[A-Za-z0-9]+/).to_s 
      when /GT-[A-Za-z0-9]+/
        ga += r.match(/GT-[A-Za-z0-9]+/)
      else
        ga += '[+] No Google Analytics found :('
      end
      unless return_ga
        puts ga
      else
        return ga
      end
    end
  end
end
