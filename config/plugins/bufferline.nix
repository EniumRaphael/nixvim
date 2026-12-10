{ lib, ... }:

{
  plugins = {
    bufferline.enable = true;
    web-devicons.enable = true;
  };
  keymaps = map (i: {
    mode = "n";
    key = "<leader>${toString (lib.mod i 10)}";
    action = "<cmd>BufferLineGoToBuffer ${toString i}<cr>";
  }) (lib.range 1 10);
}
