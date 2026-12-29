# ta (formerly tim-agent): a coding agent for the terminal. The release tarball is installed
# with npm, which comes with Homebrew's node (also the runtime ta needs).
class TimAgent < Formula
  desc "Coding agent for the terminal: small requests, any provider, extensions"
  homepage "https://github.com/dev0psai/homebrew-tim-agent"
  url "https://raw.githubusercontent.com/dev0psai/homebrew-tim-agent/main/tim-agent-0.8.77.tgz"
  sha256 "2090cb7d328aaa3167018eda2774d656115fcac623187edcb0714ca2952f1fe6"
  license "MIT"

  depends_on "node"

  def install
    # npm ships with node; install the tarball into this formula's own prefix. Homebrew unpacks the
    # tarball on its own, so hand npm the unpacked package directory (--install-links: copy it, not
    # symlink the temporary build dir; passing the staged .tgz fails: it is gone by then).
    system "npm", "install", "--prefix=#{libexec}", "--no-fund", "--no-audit", "--ignore-scripts", "--install-links", "#{buildpath}"
    # npm resolves the dependencies' ^ ranges afresh for a package dir; npm ci inside it follows
    # the shipped npm-shrinkwrap.json, so they are exactly the tree the release checked.
    pkg = libexec/"node_modules/tim-agent"
    cd(pkg) { system "npm", "ci", "--omit=dev", "--ignore-scripts", "--no-fund", "--no-audit" } if (pkg/"npm-shrinkwrap.json").exist?
    cli = pkg/"dist/cli.js"
    chmod 0755, cli
    # One tiny launcher per command, on Homebrew's node. Same node flag as the CLI's own shebang
    # (a smaller young generation: less memory per tab).
    %w[ta tim-agent].each do |cmd|
      (bin/cmd).write <<~SH
        #!/bin/bash
        exec "#{Formula["node"].opt_bin}/node" --max-semi-space-size=1 "#{cli}" "$@"
      SH
      chmod 0755, bin/cmd
    end
  end

  test do
    # "ta X.Y.Z" since the rename (0.8.75), "tim-agent X.Y.Z" before.
    assert_match(/^(ta|tim-agent) #{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/tim-agent --version").strip)
    assert_match(/^(ta|tim-agent) #{Regexp.escape(version.to_s)}$/, shell_output("#{bin}/ta --version").strip)
    assert_predicate bin/"ta", :executable?
  end
end
