class PenfieldBackup < Formula
  include Language::Python::Virtualenv

  desc "Download verified Penfield export archives from the command line"
  homepage "https://github.com/penfieldlabs/penfield-backup"
  url "https://files.pythonhosted.org/packages/71/d4/87cc46aa9f5d14cbefc7cb8769389837153093594eeacb09927b66192f2a/penfield_backup-2.0.1.tar.gz"
  sha256 "4cba9d57b43aee0407f7cc051acb8a2491973e10e6c153c6e5101191ce09c3ac"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  resource "flit-core" do
    url "https://files.pythonhosted.org/packages/d3/8b/0370578a456986d6995344967a479dd5c9d4e064681550c2a9594bb58b4a/flit_core-4.2.0.tar.gz"
    sha256 "84e4e4d8fdd45ba2613800a3ebc6834de26d47ec9746efc3719f94181137b460"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/70/b3/c19426f783614d625699a4b247faf628ea9ab1db228674491767b417f9e1/setuptools-84.2.1.tar.gz"
    sha256 "3ff8b3b5492a0aa66960f4419365a86b84e013070d4313e4d4a6894f5d64d6bc"
  end

  resource "wheel" do
    url "https://files.pythonhosted.org/packages/d0/20/50ed6bdf27dec98b568a8ae25dc599f35baa3d9709f9e83fd1edb56b9a90/wheel-0.48.0.tar.gz"
    sha256 "94800765601e9171bf5d58d066e640662842bcedcbab982b2c90787a2c987322"
  end

  def install
    venv = virtualenv_create(libexec, "python3.12")
    build_backends = %w[flit-core setuptools packaging wheel]
    build_backends.each do |name|
      venv.pip_install resource(name), build_isolation: false if resources.any? { |r| r.name == name }
    end
    venv.pip_install_and_link buildpath, build_isolation: false
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penfield-backup --version")
    assert_match "--api-key-file", shell_output("#{bin}/penfield-backup --help")
    ENV["XDG_CONFIG_HOME"] = "#{testpath}/config"
    assert_match "No cached credentials", shell_output("#{bin}/penfield-backup --logout")
  end
end
