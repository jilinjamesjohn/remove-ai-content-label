require_relative "lib/remove_ai_content_label"

Gem::Specification.new do |spec|
  spec.name          = "remove_ai_content_label"
  spec.version       = RemoveAiContentLabel::VERSION
  spec.authors       = ["Remove AI Content Label"]
  spec.email         = ["contact@removeaicontentlabel.com"]

  spec.summary       = "Scan images for C2PA, XMP and AI-related metadata markers"
  spec.description   = "A local Ruby tool for scanning files for C2PA, XMP and common AI provenance markers. Files are processed locally."
  spec.homepage      = "https://removeaicontentlabel.com/"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 3.0"

  spec.files = Dir["lib/**/*.rb", "exe/*", "README.md", "LICENSE"]
  spec.bindir = "exe"
  spec.executables = ["remove-ai-content-label"]
  spec.require_paths = ["lib"]

  spec.metadata = {
    "homepage_uri" => "https://removeaicontentlabel.com/",
    "source_code_uri" => "https://github.com/jilinjamesjohn/remove-ai-content-label",
    "changelog_uri" => "https://github.com/jilinjamesjohn/remove-ai-content-label/releases"
  }
end
