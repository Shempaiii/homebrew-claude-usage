class AgySwiftbarWidget < Formula
  desc "SwiftBar widget for monitoring agy usage"
  homepage "https://github.com/Shempaiii/Claude-Usage-Tracker"
  url "https://github.com/Shempaiii/Claude-Usage-Tracker.git", branch: "main"
  version "1.0.0"

  depends_on "python@3.12"
  depends_on "tmux"

  def install
    # The files are in SwiftBar-Widget
    (share/"agy-swiftbar-widget").install "SwiftBar-Widget/agy_usage.30s.py"
    (share/"agy-swiftbar-widget").install "SwiftBar-Widget/get_agy_usage.sh"
    (share/"agy-swiftbar-widget").install "SwiftBar-Widget/setup_widget.sh"
  end

  def caveats
    <<~EOS
      To use this SwiftBar widget, run the setup script:
        bash #{share}/agy-swiftbar-widget/setup_widget.sh
        
      Alternatively, symlink the python script to your SwiftBar plugins folder:
        ln -sf #{share}/agy-swiftbar-widget/agy_usage.30s.py ~/path/to/your/swiftbar/plugins/
    EOS
  end
end
