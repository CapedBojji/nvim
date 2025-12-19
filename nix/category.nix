{ pkgs, settings, categories, extra, name, mkPlugin, ... }@packageDef: {
  # to define and use a new category, simply add a new list to a set here, 
  # and later, you will include categoryname = true; in the set you
  # provide when you build the package using this builder function.
  # see :help nixCats.flake.outputs.packageDefinitions for info on that section.

  # lspsAndRuntimeDeps:
  # this section is for dependencies that should be available
  # at RUN TIME for plugins. Will be available to PATH within neovim terminal
  # this includes LSPs
  lspsAndRuntimeDeps = with pkgs; {
    general = [
      universal-ctags
      curl
      # NOTE:
      # lazygit
      # Apparently lazygit when launched via snacks cant create its own config file
      # but we can add one from nix!
      (pkgs.writeShellScriptBin "lazygit" ''
        exec ${pkgs.lazygit}/bin/lazygit --use-config-file ${pkgs.writeText "lazygit_config.yml" ""} "$@"
      '')
      ripgrep
      fd
      stdenv.cc.cc
      lua-language-server
      nil # I would go for nixd but lazy chooses this one idk
      stylua
    ];
  };

  # NOTE: lazy doesnt care if these are in startupPlugins or optionalPlugins
  # also you dont have to download everything via nix if you dont want.
  # but you have the option, and that is demonstrated here.
  startupPlugins = with pkgs.vimPlugins; {
    general = [
      # LazyVim
      lazy-nvim
      LazyVim
      bufferline-nvim
      lazydev-nvim
      conform-nvim
      flash-nvim
      friendly-snippets
      gitsigns-nvim
      grug-far-nvim
      noice-nvim
      lualine-nvim
      nui-nvim
      nvim-lint
      nvim-lspconfig
      nvim-treesitter-textobjects
      nvim-ts-autotag
      ts-comments-nvim
      blink-cmp
      nvim-web-devicons
      persistence-nvim
      plenary-nvim
      telescope-fzf-native-nvim
      telescope-nvim
      todo-comments-nvim
      tokyonight-nvim
      trouble-nvim
      vim-illuminate
      vim-startuptime
      which-key-nvim
      snacks-nvim
      nvim-treesitter-textobjects
      nvim-treesitter.withAllGrammars
      # This is for if you only want some of the grammars
      # (nvim-treesitter.withPlugins (
      #   plugins: with plugins; [
      #     nix
      #     lua
      #   ]
      # ))

      # tmux integration
      vim-tmux-navigator
      opencode-nvim

      # sometimes you have to fix some names
      { plugin = catppuccin-nvim; name = "catppuccin"; }
      { plugin = mini-ai; name = "mini.ai"; }
      { plugin = mini-icons; name = "mini.icons"; }
      { plugin = mini-pairs; name = "mini.pairs"; }
      # you could do this within the lazy spec instead if you wanted
      # and get the new names from `:NixCats pawsible` debug command
      { plugin = gruvbox-nvim; name = "gruvbox";}
    ];
  };

  # not loaded automatically at startup.
  # use with packadd and an autocommand in config to achieve lazy loading
  # NOTE: this template is using lazy.nvim so, which list you put them in is irrelevant.
  # startupPlugins or optionalPlugins, it doesnt matter, lazy.nvim does the loading.
  # I just put them all in startupPlugins. I could have put them all in here instead.
  optionalPlugins = {

    };

  # shared libraries to be added to LD_LIBRARY_PATH
  # variable available to nvim runtime
  sharedLibraries = {
    general = with pkgs; [
      # libgit2
    ];
  };

  # environmentVariables:
  # this section is for environmentVariables that should be available
  # at RUN TIME for plugins. Will be available to path within neovim terminal
  environmentVariables = {
    test = {
      CATTESTVAR = "It worked!";
    };
  };

  # If you know what these are, you can provide custom ones by category here.
  # If you dont, check this link out:
  # https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
  extraWrapperArgs = {
    test = [
      '' --set CATTESTVAR2 "It worked again!"''
    ];
  };

  # lists of the functions you would have passed to
  # python.withPackages or lua.withPackages

  # get the path to this python environment
  # in your lua config via
  # vim.g.python3_host_prog
  # or run from nvim terminal via :!<packagename>-python3
  python3.libraries = {
    test = [ (_:[]) ];
  };
  # populates $LUA_PATH and $LUA_CPATH
  extraLuaPackages = {
    test = [ (_:[]) ];
  };
}
