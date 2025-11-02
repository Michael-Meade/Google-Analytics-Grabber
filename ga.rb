require_relative "lib/google_analytics_grabber"

ga = GoogleAnalyticsGrabber::GA.new

ga.url = "g-form.com"


puts "RETURN THE GA: "
puts ga.extract(return_ga: true)


puts "PRINT THE GA: "
ga.extract
