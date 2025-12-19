{
  # These are the names of your packages
  # you can include as many as you wish.
  nvim = { pkgs, name, mkPlugin, ... }: {
    # they contain a settings set defined above
    # see :help nixCats.flake.outputs.settings
    settings = {
      suffix-path = true;
      suffix-LD = true;
      wrapRc = true;
      # IMPORTANT:
      # your alias may not conflict with your other packages.
      # aliases = [ "vim" ];
      # neovim-unwrapped = inputs.neovim-nightly-overlay.packages.${pkgs.stdenv.hostPlatform.system}.neovim;
      hosts.python3.enable = true;
      hosts.node.enable = true;
    };
    # and a set of categories that you want
    # (and other information to pass to lua)
    categories = {
      general = true;
      test = false;
    };
    extra = {};
  };
  # an extra test package with normal lua reload for fast edits
  # nix doesnt provide the config in this package, allowing you free reign to edit it.
  # then you can swap back to the normal pure package when done.
  testnvim = { pkgs, mkPlugin, ... }: {
    settings = {
      suffix-path = true;
      suffix-LD = true;
      wrapRc = false;
      unwrappedCfgPath = "os.getenv('HOME') .. '/some/path/to/your/config'";
    };
    categories = {
      general = true;
      test = false;
    };
    extra = {};
  };
}
