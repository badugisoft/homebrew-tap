class IptimeFwChecker < Formula
  desc "Web UI tool to check ipTIME router firmware versions and release notes"
  homepage "https://github.com/badugisoft/iptime-fw-checker"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_arm64.tar.gz"
      sha256 "77abde2f4bbd07ee7bdb91160d94f49d3163e24d7cf4629e013313e0d019851f"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_amd64.tar.gz"
      sha256 "9d4288dbce7fdb418778c80082b49ba0045ee3c5e98913a4b88486038f79f402"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_arm64.tar.gz"
      sha256 "f83e600be31fa555293c516faba98adafdf49300bf70f6a0da5a1cbbf2fe1a74"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_amd64.tar.gz"
      sha256 "8b2d6d97ea40cb7d693730b4d83445eaac69b21b8c06e749e62594a56ac3ab37"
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
