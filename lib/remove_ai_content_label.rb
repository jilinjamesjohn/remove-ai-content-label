# frozen_string_literal: true

require "json"

module RemoveAiContentLabel
  VERSION = "0.1.0"

  C2PA_MARKERS = %w[c2pa C2PA jumb c2ma c2cl c2cs c2as].freeze

  XMP_MARKERS = [
    "http://ns.adobe.com/xap/1.0/",
    "<x:xmpmeta",
    "xmlns:xmp"
  ].freeze

  AI_MARKERS = [
    "Firefly",
    "Midjourney",
    "Stable Diffusion",
    "DALL-E",
    "Content Credentials",
    "Made with AI"
  ].freeze

  Result = Struct.new(
    :path, :size, :has_c2pa, :has_xmp, :has_ai_hint, :matched,
    keyword_init: true
  ) do
    def flagged?
      has_c2pa || has_xmp || has_ai_hint
    end

    def to_h
      members.to_h { |member| [member, self[member]] }.merge(flagged: flagged?)
    end
  end

  module_function

  def analyze(path)
    data = File.binread(path)

    c2pa = C2PA_MARKERS.select { |marker| data.include?(marker) }
    xmp = XMP_MARKERS.select { |marker| data.include?(marker) }
    ai = AI_MARKERS.select { |marker| data.include?(marker) }

    Result.new(
      path: path,
      size: data.bytesize,
      has_c2pa: !c2pa.empty?,
      has_xmp: !xmp.empty?,
      has_ai_hint: !ai.empty?,
      matched: (c2pa + xmp + ai).uniq
    )
  end
end
