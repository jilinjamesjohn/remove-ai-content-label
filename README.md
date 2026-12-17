# Remove AI Content Label

A lightweight Ruby tool for scanning files for C2PA, XMP and common AI-related metadata markers. [remove AI content labels](https://removeaicontentlabel.com/)

## Features

- Detect common C2PA byte markers.
- Detect XMP metadata markers.
- Identify common AI-related text hints.
- Scan multiple files.
- Generate JSON reports.
- Process files locally without uploading them.

Note: This is a byte-level marker scanner, not a complete metadata parser or C2PA validator. It does not remove or modify metadata.

## Installation

    gem install remove_ai_content_label

## Usage

    remove-ai-content-label photo.jpg
    remove-ai-content-label --json photo.jpg
    remove-ai-content-label photo.jpg image.png image.webp

## Ruby Usage

    require "remove_ai_content_label"
    result = RemoveAiContentLabel.analyze("photo.jpg")
    puts result.flagged?

## Website

https://removeaicontentlabel.com/

## License

MIT
## Installation

Install the gem from GitHub Packages:

```bash
gem install remove_ai_content_label \
  --source https://rubygems.pkg.github.com/jilinjamesjohn
```

## Project Links

- Website: https://removeaicontentlabel.com/
- GitHub Repository: https://github.com/jilinjamesjohn/remove-ai-content-label
- GitHub Package: https://github.com/jilinjamesjohn/remove-ai-content-label/pkgs/rubygems/remove_ai_content_label
