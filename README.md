# GoogleAnalyticsGrabber
Grab the Google analytics from any sites that has one. It uses regexs to match the source code of the 
site. If I find new ones I will keep adding them as needed. 


## Installation

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install google_analytics_grabber
```

## Usage

```ruby
require_relative "lib/google_analytics_grabber"

ga = GoogleAnalyticsGrabber::GA.new

ga.url = "g-form.com"
puts "RETURN THE GA: "
puts ga.extract(return_ga: true)


puts "PRINT THE GA: "
ga.extract

```

## Development

After checking out the repo, run `bin/setup` to install dependencies. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/google_analytics_grabber.
