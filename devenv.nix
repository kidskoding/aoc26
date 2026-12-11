{
  pkgs,
  config,
  ...
}: {
  languages.zig = {
    enable = true;
    lsp.enable = true;
    version = "master";
  };

  packages = with pkgs; [
    alejandra # nix formatter !!
  ];

  # format before every commit
  git-hooks.hooks = {
    alejandra.enable = true;
    zig-fmt = {
      enable = true;
      name = "zig fmt";
      entry = "${config.languages.zig.package}/bin/zig fmt";
      files = "\\.zig$";
    };
  };
}
