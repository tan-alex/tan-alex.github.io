# Local-preview shim only: Ruby 3.2+ removed Object#tainted?, which Liquid 4.0.3
# (pinned by the github-pages gem) still calls. GitHub Pages builds in safe mode
# and ignores _plugins, so this has no effect on the live site.
class Object
  def tainted?; false; end unless method_defined?(:tainted?)
end
