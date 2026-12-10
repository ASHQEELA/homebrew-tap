class MyshellPy < Formula
  include Language::Python::Virtualenv

  desc "Unix-style shell written in Python, with a full-screen app and a guide called Pip"
  homepage "https://github.com/ASHQEELA/myshell"
  url "https://files.pythonhosted.org/packages/source/m/myshell-py/myshell_py-0.16.0.tar.gz"
  sha256 "7fb8d9f8bb5d0d2ae500dd545c55b193ef646e7d4cf3fae0cda05614e7978508"
  license :cannot_represent

  depends_on "python@3.13"
  depends_on "node" => :recommended # the full-screen app needs Node.js 20 or newer

  # The workflow fills in the packages below from PyPI.
  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/7d/ea/39b988c938f75cb75d7045b5c69f8bfed47ee2152c8837fb403de29d6fb8/prompt_toolkit-3.0.53.tar.gz"
    sha256 "9ec8a0ad96d5c56148b3f914aa79c1564c3fde5d2e6b876e7bc327e353cf8fa6"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/26/a7/47de4acf6d05145685a9c8ac9de666af935a1cf491197e8add76d4c4f21d/wcwidth-0.9.6.tar.gz"
    sha256 "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "hi", shell_output("#{bin}/myshell -c 'echo hi'")
  end
end
