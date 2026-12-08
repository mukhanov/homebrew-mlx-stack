cask "mlx-stack" do
  version "0.2.2"
  sha256 "449188b1ad674e6c6eba6f89bd6e7faa47469641427b4039d6676862616e40ec"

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
