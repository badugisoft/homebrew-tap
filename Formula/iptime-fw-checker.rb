class IptimeFwChecker < Formula
  desc "Web UI tool to check ipTIME router firmware versions and release notes"
  homepage "https://github.com/badugisoft/iptime-fw-checker"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_arm64.tar.gz"
      sha256 "e5da4da8f2eb89a74f19e0afd65b2b516522e56d8f043f7eaa373071976aa30c"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_darwin_amd64.tar.gz"
      sha256 "da7ecd6797bb4d9b929d432f98bb70b1d483256169bf5cdcef2d8449f9f4421e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_arm64.tar.gz"
      sha256 "79789d5079528f9a8fd7155375e8c99f2826a534cbea5c3a32e8a8fa1368e1ea"
    end

    on_intel do
      url "https://github.com/badugisoft/iptime-fw-checker/releases/download/v#{version}/iptime-fw-checker_v#{version}_linux_amd64.tar.gz"
      sha256 "5fc8f522d8e3a64872f7c32f2a391f64bee75b10133f2c5d89cf5f940c83fd3c"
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
