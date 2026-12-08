class IptimeFwChecker < Formula
  desc "Web UI tool to check ipTIME router firmware versions and release notes"
  homepage "https://github.com/badugisoft/iptime-fw-checker"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_arm64.tar.gz"
      sha256 "f046b48c2286c4a1363e8fbffbdad7956c77e2c35e2cc12aacb8d06d0d0a4360"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_amd64.tar.gz"
      sha256 "744c4f7123790c3743b6c8e228c70e6bfc4579c446d48be735bf3730453aa4e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_arm64.tar.gz"
      sha256 "a7fb0e7e498d2ddef2a655cd883b3459c939f8532d3c121f0b8207f84a9ad9b8"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_amd64.tar.gz"
      sha256 "931a7a542baa85cc5154ab13a1ea22e5e56cfe3b8ca4a2594e1a37bebfac7f58"
    end
  end

  def install
    bin.install "iptime-fw-checker"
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
