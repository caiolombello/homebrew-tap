class Bornage < Formula
  desc "Read-only AWS inventory for people and terminal agents"
  homepage "https://caiolombello.github.io/bornage/"
  url "https://github.com/caiolombello/bornage/archive/refs/tags/v0.12.0.tar.gz"
  sha256 "5a6e83dcb2d465cd9f187e5d594a1d63caf384dd9272d6370023f86d7e8c73b8"
  license "Apache-2.0"
  head "https://github.com/caiolombello/bornage.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = "-X github.com/caiolombello/bornage/internal/cli.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/bornage"
    generate_completions_from_executable(bin/"bornage", "completion")
    pkgshare.install "config.example.json", "skills"
  end

  def caveats
    <<~EOS
      bornage reads AWS through the AWS CLI v2, or through Steampipe for SQL.
      Neither is installed with it. For the AWS CLI:
        brew install awscli
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bornage --version")
    policy = JSON.parse(shell_output("#{bin}/bornage policy"))
    actions = policy["Statement"].flat_map { |s| s["Action"] }
    assert_includes actions, "ec2:DescribeInstances"
  end
end
