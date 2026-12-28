class PenfieldLiberate < Formula
  include Language::Python::Virtualenv

  desc "Turn Claude and ChatGPT exports into a portable local Markdown vault"
  homepage "https://github.com/penfieldlabs/penfield-liberate"
  url "https://files.pythonhosted.org/packages/69/36/1543524393ffa0419897885275789e2b8ff23c99cff988df8a2baebe4e96/penfield_liberate-0.1.1.tar.gz"
  sha256 "9bf63205d2332c781190787f165b9b1874e4123347bd7d02a4f277bd6b16492b"
  license "AGPL-3.0-or-later"
  revision 1

  depends_on "python@3.12"

  resource "calver" do
    url "https://files.pythonhosted.org/packages/4a/96/0c57e3e228ffc54074867406b659b197678674f1f0bf600d114965289834/calver-2025.10.20.tar.gz"
    sha256 "c98b376c2424642224d456b2f70c51402343e008c63d204634665e1a2a2835f5"
  end

  resource "flit-core" do
    url "https://files.pythonhosted.org/packages/69/59/b6fc2188dfc7ea4f936cd12b49d707f66a1cb7a1d2c16172963534db741b/flit_core-3.12.0.tar.gz"
    sha256 "18f63100d6f94385c6ed57a72073443e1a71a4acb4339491615d0f16d6ff01b2"
  end

  resource "hatchling" do
    url "https://files.pythonhosted.org/packages/7a/f1/e47b937226ae3b093bbd0132eb0b7ee5bfad12c2b5324afd10ae49946b05/hatchling-1.33.0.tar.gz"
    sha256 "4c422bd4d554fcff5de5b73e9596f85e41e9f97f7e553d8f7595ecb31a627bef"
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

  resource "pathspec" do
    url "https://files.pythonhosted.org/packages/5a/82/42f767fc1c1143d6fd36efb827202a2d997a375e160a71eb2888a925aac1/pathspec-1.1.1.tar.gz"
    sha256 "17db5ecd524104a120e173814c90367a96a98d07c45b2e10c2f3919fff91bf5a"
  end

  resource "penfield-import" do
    url "https://files.pythonhosted.org/packages/eb/5a/7198d8c3357b21d6fa88ca0f9dcad218a31fa48f61e9b597078864dcafad/penfield_import-2.0.2.tar.gz"
    sha256 "4caf1b2f60d071e64f6784b24e298b9b7dbc9e1517fac5b35d10ad298bdfb77d"
  end

  resource "pluggy" do
    url "https://files.pythonhosted.org/packages/bf/db/7fc19e6f2dc92a966727031389fc2e08b558f0f25eb7403c1119ad4713cd/pluggy-1.7.0.tar.gz"
    sha256 "d1eaa46ebb595891b860ab086b4d09c8588af65ebd4361b8e8f4bb8920b90ba8"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  resource "setuptools" do
    url "https://files.pythonhosted.org/packages/70/b3/c19426f783614d625699a4b247faf628ea9ab1db228674491767b417f9e1/setuptools-84.2.1.tar.gz"
    sha256 "3ff8b3b5492a0aa66960f4419365a86b84e013070d4313e4d4a6894f5d64d6bc"
  end

  resource "setuptools-scm" do
    url "https://files.pythonhosted.org/packages/85/d8/fc143f88819ccf10ba2388ba86732ee2de193e578234e25a783f6cc14bf7/setuptools_scm-10.3.4.tar.gz"
    sha256 "a69f28bfc245608781205e912faae437c2b2165773afa4e7b979d77447a69dd2"
  end

  resource "trove-classifiers" do
    url "https://files.pythonhosted.org/packages/bf/93/af436dfaa845cab5d96f0adbc1e4f3730532d37fa249e4eb796fb1d7fc82/trove_classifiers-2026.9.21.13.tar.gz"
    sha256 "0a9ebc8d4e2f3e8a22848c5258033035bec17a3012ac3fea16dbaa764489eb71"
  end

  resource "vcs-versioning" do
    url "https://files.pythonhosted.org/packages/ad/e7/2a691db7d076b75d099fdba1a14cd966931f2aeb591e77f6d22f15097326/vcs_versioning-2.6.0.tar.gz"
    sha256 "22e9159288e2d8bca2fa6f6c31c34c9c66aec157f60e9e526f5d160d2516d60f"
  end

  resource "wheel" do
    url "https://files.pythonhosted.org/packages/d0/20/50ed6bdf27dec98b568a8ae25dc599f35baa3d9709f9e83fd1edb56b9a90/wheel-0.48.0.tar.gz"
    sha256 "94800765601e9171bf5d58d066e640662842bcedcbab982b2c90787a2c987322"
  end

  def install
    venv = virtualenv_create(libexec, "python3.12")
    ENV["PYYAML_FORCE_CYTHON"] = "0"
    ENV["PYYAML_FORCE_LIBYAML"] = "0"
    build_backends = %w[
      flit-core
      setuptools
      packaging
      wheel
      vcs-versioning
      setuptools-scm
      calver
      pathspec
      pluggy
      trove-classifiers
      hatchling
    ]
    build_backends.each do |name|
      venv.pip_install resource(name), build_isolation: false if resources.any? { |r| r.name == name }
    end
    runtime_resources = resources.reject { |r| build_backends.include?(r.name) }
    venv.pip_install runtime_resources, build_isolation: false unless runtime_resources.empty?
    venv.pip_install_and_link buildpath, build_isolation: false
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/penfield-liberate --version")
    refute_path_exists bin/"penfield-import"

    work = testpath.realpath
    sample = work/"sample"
    sample.mkpath
    (sample/"conversations.json").write <<~JSON
      [
        {
          "uuid": "c1",
          "name": "Homebrew smoke test",
          "created_at": "2026-01-01T10:00:00Z",
          "updated_at": "2026-01-01T10:05:00Z",
          "chat_messages": [
            {
              "uuid": "m1",
              "sender": "human",
              "text": "Hello from Homebrew test",
              "created_at": "2026-01-01T10:00:00Z",
              "content": [{"type": "text", "text": "Hello from Homebrew test"}]
            },
            {
              "uuid": "m2",
              "sender": "assistant",
              "text": "Smoke test succeeded.",
              "created_at": "2026-01-01T10:01:00Z",
              "content": [{"type": "text", "text": "Smoke test succeeded."}]
            }
          ]
        }
      ]
    JSON
    (sample/"memories.json").write <<~JSON
      [
        {
          "conversations_memory": "User prefers concise Rust and Python CLI tools."
        }
      ]
    JSON

    system bin/"penfield-liberate", "export", sample, "-o", work/"out"
    system bin/"penfield-liberate", "verify", work/"out/vault"
    assert_path_exists work/"out/vault/INDEX.md"
    system bin/"penfield-liberate", "bundle", work/"out/vault", "-o", work/"bundle.zip"
    assert_path_exists work/"bundle.zip"
    push_out = shell_output("#{bin}/penfield-liberate push #{work}/bundle.zip --dry-run")
    assert_match "ZIP Import Dry Run", push_out
  end
end
