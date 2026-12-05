cask "mlx-stack" do
  version "0.2.0"
  sha256 "151f03787007680223496cc374e206ba62b36f455a6adfb9d43f2c7e0eb74386"

  url "https://raw.githubusercontent.com/mukhanov/mlx-stack/v#{version}/releases/MLXStack-v#{version}.zip"
  name "MLX Stack"
  desc "Native menu-bar app for local LLM and image models (MLX, llama.cpp, MFLUX)"
  homepage "https://github.com/mukhanov/mlx-stack"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MLX Stack.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/MLX Stack.app"]
  end

  caveats do
    <<~EOS
      MLX Stack is ad-hoc signed. Homebrew verified the archive SHA-256 and
      removed Gatekeeper quarantine from the verified app so its bundled uv
      and backend can run. Direct ZIP installation requires the same explicit
      xattr step documented in the README.
    EOS
  end
end
