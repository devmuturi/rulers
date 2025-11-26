# frozen_string_literal: true

require_relative "lib/rulers/version"

Gem::Specification.new do |spec|
  spec.name          = "rulers"
  spec.version       = Rulers::VERSION
  spec.authors       = ["devmuturi"]
  spec.email         = ["muturinjonge09@gmail.com"]

  spec.summary       = "Mini version of Rails framework"
  spec.description   = "A simple web framework inspired by Ruby on Rails, designed for educational purposes and small web applications."
  spec.homepage      = "https://github.com/devmuturi/rulers"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["allowed_push_host"] = "TODO: Set to your gem server 'https://example.com'"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/devmuturi/rulers"
  spec.metadata["changelog_uri"] = "https://github.com/devmuturi/rulers/CHANGELOG.md"

  # safer way to select files, avoids including gemspec
  spec.files = Dir.chdir(__dir__) do
    Dir["lib/**/*"] + Dir["exe/*"]  # include library files and executables
  end

  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # dependencies
  spec.add_dependency "rack", "~> 3.2"

end
