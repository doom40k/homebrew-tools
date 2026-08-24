class Markmax < Formula
  desc "markmax 书签同步 CLI（本机缓存 + 服务端双向同步）"
  homepage "https://github.com/doom40k/markmax"
  url "https://github.com/doom40k/markmax/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5339bb536d59559f3f8aabbe2dffcd854152da234f5aa03d0bba09fed6891c31"

  depends_on "rust" => :build

  def install
    # CLI crate 位于仓库 cli/ 子目录（仓库根无 workspace）
    cd "cli" do
      system "cargo", "install", *std_cargo_args
    end
  end

  service do
    run [opt_bin/"markmax-sync"]
    keep_alive true
    log_path "/tmp/markmax.log"
    error_log_path "/tmp/markmax.log"
    require_root false
  end

  def caveats
    <<~EOS
      首次使用请先在终端完成配置：markmax-sync --config
      然后可常驻后台：brew services start markmax
      （文件变更即时同步 + 每 3 分钟定时同步）
    EOS
  end
end
