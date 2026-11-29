class IptimeFwChecker < Formula
  desc "Web UI tool to check ipTIME router firmware versions and release notes"
  homepage "https://github.com/badugisoft/iptime-fw-checker"
  url "https://github.com/badugisoft/iptime-fw-checker/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "68a1a9ec200fcfe2cad07aa82dfb1485592399ef2d61a144de6d3773ebf7c24e"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/server"
  end

  service do
    run [opt_bin/"iptime-fw-checker"]
    keep_alive true
    working_dir var/"iptime-fw-checker"
    log_path var/"log/iptime-fw-checker.log"
    error_log_path var/"log/iptime-fw-checker.log"
  end

  test do
    port = free_port
    ENV["PORT"] = port.to_s
    ENV["CACHE_PATH"] = (testpath/"cache.json").to_s
    pid = fork { exec bin/"iptime-fw-checker" }
    sleep 1
    assert_match '"status":"ok"', shell_output("curl -s http://127.0.0.1:#{port}/api/health")
  ensure
    Process.kill("TERM", pid) if pid
    Process.wait(pid) if pid
  end
end
