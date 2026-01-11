class Ufbt < Formula
  include Language::Python::Virtualenv

  desc "Micro Flipper Build Tool for building Flipper Zero applications"
  homepage "https://github.com/flipperdevices/homebrew-flipper"
  url "https://pypi.org/packages/source/u/ufbt/ufbt-0.2.6.tar.gz"
  sha256 "4f1a858858598ed2e25bbab69e2ea604bc00758c3b1e8ecf897a29866157363b"
  license "GPL-3.0-only"

  depends_on "python@3.12"

  resource "oslex" do
    url "https://pypi.org/packages/source/o/oslex/oslex-0.1.3.tar.gz"
    sha256 "1ed4cd82c75df2a8bcb0da34400984183753933155d0c7d999fa533137685f2d"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin / "ufbt", "--help"
    system bin / "ufbt-bootstrap", "--help"
  end
end
