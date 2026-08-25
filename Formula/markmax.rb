class Markmax < Formula
  desc "markmax 书签同步 CLI（本机缓存 + 服务端双向同步）"
  homepage "https://github.com/doom40k/markmax"
  version "0.1.0"

  # CI 预编译二进制，免本地 Rust 编译（.github/workflows/release.yml 产出）
  on_arm do
    url "https://github.com/doom40k/markmax/releases/download/v0.1.0/markmax-sync-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "d75711d40ce45e94c0f7ac11487082a438492d0603501c18a2dc69c061c34ba6"
  end
  on_intel do
    url "https://github.com/doom40k/markmax/releases/download/v0.1.0/markmax-sync-v0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "c28f42eb626d95694d6a47898ee53be11e90b082d5ba89d0ff74105bcdc73206"
  end

  def install
    bin.install "markmax-sync"
  end

  service do
    run [opt_bin/"markmax-sync"]
    keep_alive true
    # Homebrew 规范日志位置：$(brew --prefix)/var/log/markmax.log
    log_path var/"log/markmax.log"
    error_log_path var/"log/markmax.log"
    require_root false
  end

  def caveats
    <<~EOS
      首次使用请先在终端完成配置：markmax-sync --config
      然后可常驻后台：brew services start markmax
      （文件变更即时同步 + 每 3 分钟定时同步）
      日志：$(brew --prefix)/var/log/markmax.log
    EOS
  end
end
