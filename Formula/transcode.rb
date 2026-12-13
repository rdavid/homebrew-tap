# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 David Rabkin
# SPDX-License-Identifier: 0BSD

# Installs transcode and its runtime gems into a private GEM_HOME.
class Transcode < Formula
  desc "Transcodes, inspects, and converts videos"
  homepage "https://rdavid.github.io/transcode/"
  url "https://rubygems.org/downloads/transcode-1.0.7.gem"
  sha256 "b698c858dbb8f03882611f4ee13b0dbdbc56c56c4052b7c50df4b831520a6d65"
  license "0BSD"

  depends_on "ffmpeg"
  depends_on "handbrake"
  depends_on "mkvtoolnix"
  depends_on "mp4v2"
  depends_on "ruby"

  resource "ellipsized" do
    url "https://rubygems.org/downloads/ellipsized-0.3.0.gem"
    sha256 "678a87ada7a0b91352fd622c3c672df53c0f3d0e025a92f9a12ab206157814f7"
  end

  resource "terminal-table" do
    url "https://rubygems.org/downloads/terminal-table-4.1.0.gem"
    sha256 "420b206116f1c8c68719814100ed760c57c61e12ae250f973a904b55f45c3266"
  end

  resource "unicode-display_width" do
    url "https://rubygems.org/downloads/unicode-display_width-3.3.0.gem"
    sha256 "4b7aa66a4b11db50f6f7e98411215cd0dd10eaecb665d36eec5bcacb3fa0b613"
  end

  resource "unicode-emoji" do
    url "https://rubygems.org/downloads/unicode-emoji-4.3.0.gem"
    sha256 "11c02fa73290378c066bb0562cd4c87d8e1b706fbbe0059ca12746a4244de8ce"
  end

  resource "video_transcoding" do
    url "https://rubygems.org/downloads/video_transcoding-0.25.3.gem"
    sha256 "0f48627915f91a86633c06393f938cd0b9048a348f93ba833b51a57d91815ed2"
  end

  def install
    ENV["GEM_HOME"] = libexec
    resources.each do |r|
      r.stage do
        system "gem", "install", Dir["*.gem"].first,
               "--ignore-dependencies", "--no-document",
               "--install-dir", libexec
      end
    end
    system "gem", "install", Dir["*.gem"].first,
           "--ignore-dependencies", "--no-document",
           "--install-dir", libexec
    bin.install Dir[libexec/"bin/*"]
    bin.env_script_all_files(libexec/"bin", GEM_HOME: ENV.fetch("GEM_HOME"))
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/transcode --version")
    assert_match "transcode-video",
                 shell_output("#{bin}/transcode-video --help")
  end
end
