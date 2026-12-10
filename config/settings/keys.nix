{
  keymaps = [
    {
      mode = [
        "n"
        "x"
      ];
      key = "d";
      action = "\"_d";
    }
    {
      mode = [
        "n"
        "x"
      ];
      key = "D";
      action = "\"_D";
    }
    {
      mode = [
        "i"
        "n"
      ];
      key = "<C-s>";
      action = "<cmd>wa<cr>";
    }
    {
      mode = "i";
      key = "<C-h>";
      action = "<Left>";
    }
    {
      mode = "i";
      key = "<C-j>";
      action = "<Down>";
    }
    {
      mode = "i";
      key = "<C-k>";
      action = "<Up>";
    }
    {
      mode = "i";
      key = "<C-l>";
      action = "<Right>";
    }
    {
      mode = "n";
      key = "<esc><esc>";
      action = "<cmd>nohl<cr>";
    }
    {
      mode = "n";
      key = "<leader>v";
      action = "<cmd>vs<cr>";
    }
    {
      mode = "n";
      key = "<leader>h";
      action = "<cmd>split<cr>";
    }
    {
      mode = "n";
      key = "<leader>n";
      action = "<cmd>tabnew<cr>";
    }
    # Terminals send <C-_> for Ctrl+/; remap onto the built-in gc operator.
    {
      mode = "n";
      key = "<C-_>";
      action = "gcc";
      options.remap = true;
    }
    {
      mode = "x";
      key = "<C-_>";
      action = "gc";
      options.remap = true;
    }
  ];
}
