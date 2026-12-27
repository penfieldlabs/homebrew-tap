class PenfieldImport < Formula
  include Language::Python::Virtualenv

  desc "Import Obsidian vault notes or Penfield export ZIPs into Penfield"
  homepage "https://github.com/penfieldlabs/penfield-import"
  url "https://files.pythonhosted.org/packages/eb/5a/7198d8c3357b21d6fa88ca0f9dcad218a31fa48f61e9b597078864dcafad/penfield_import-2.0.2.tar.gz"
  sha256 "4caf1b2f60d071e64f6784b24e298b9b7dbc9e1517fac5b35d10ad298bdfb77d"
  license "AGPL-3.0-or-later"

  depends_on "python@3.12"

  resource "flit-core" do
    url "https://files.pythonhosted.org/packages/69/59/b6fc2188dfc7ea4f936cd12b49d707f66a1cb7a1d2c16172963534db741b/flit_core-3.12.0.tar.gz"
    sha256 "18f63100d6f94385c6ed57a72073443e1a71a4acb4339491615d0f16d6ff01b2"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/38/71/3b932df36c1a044d397a1f92d1cf91ee0a503d91e470cbd670aa66b07ed0/markdown-it-py-3.0.0.tar.gz"
    sha256 "e3f60a94fa066dc52ec76661e37c851cb232d92f9886b15cb560aaada2df8feb"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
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
    ENV["PYYAML_FORCE_CYTHON"] = "0"
    ENV["PYYAML_FORCE_LIBYAML"] = "0"
    build_backends = %w[flit-core setuptools packaging wheel]
    build_backends.each do |name|
      venv.pip_install resource(name), build_isolation: false if resources.any? { |r| r.name == name }
    end
    runtime_resources = resources.reject { |r| build_backends.include?(r.name) }
    venv.pip_install runtime_resources, build_isolation: false unless runtime_resources.empty?
    venv.pip_install_and_link buildpath, build_isolation: false
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penfield-import --version")

    vault = testpath/"vault"
    vault.mkpath
    (vault/"sample-note.md").write <<~MARKDOWN
      ---
      title: Homebrew Smoke Test
      tags:
        - homebrew
      related:
        - "[[linked-note]]"
      ---
      # Homebrew Smoke Test

      Verifies offline YAML and [[linked-note]] parsing.
    MARKDOWN
    (vault/"linked-note.md").write <<~MARKDOWN
      ---
      title: Linked Note
      ---
      Target note for relationship parsing.
    MARKDOWN

    output = shell_output("#{bin}/penfield-import --dry-run --relationships both #{vault}")
    assert_match "Total notes:       2", output
    assert_match "Relationships:     1", output
  end
end
