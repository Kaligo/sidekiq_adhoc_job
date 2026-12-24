# frozen_string_literal: true

RSpec.describe 'sidekiq_adhoc_job.gemspec' do
  it 'packages every file in lib' do
    root = File.expand_path('..', __dir__)
    lib_files = Dir.chdir(root) { Dir['lib/**/*'].select { |path| File.file?(path) } }

    gemspec = Gem::Specification.load(File.join(root, 'sidekiq_adhoc_job.gemspec'))

    expect(gemspec.files).to match_array(lib_files)
  end
end
