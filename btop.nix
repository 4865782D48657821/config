{ config, pkgs, ... }:

{
  programs.btop = {
    enable = true;
    settings = {
      # Theme-Einstellungen
      color_theme = "catppuccin_frappe"; # Nix nutzt meist integrierte Themes oder Namen
      theme_background = false;
      truecolor = true;

      # Layout & UI
      presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      rounded_corners = true;
      graph_symbol = "braille";
      shown_boxes = "mem net proc cpu";
      update_ms = 2000;
      vim_keys = true; # Auf True gesetzt, da du Vim-User bist ;)

      # Prozesse
      proc_sorting = "threads";
      proc_reversed = false;
      proc_tree = true;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = false;
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      proc_info_smaps = false;
      proc_left = false;

      # CPU
      cpu_graph_upper = "Auto";
      cpu_graph_lower = "Auto";
      cpu_invert_lower = true;
      cpu_single_graph = false;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      show_coretemp = true;
      temp_scale = "celsius";
      show_cpu_freq = true;

      # Speicher & Disks
      mem_graphs = true;
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      swap_disk = true;
      show_disks = true;
      only_physical = true;
      use_fstab = true;
      show_io_stat = true;
      io_mode = true;

      # Netzwerk
      net_auto = true;
      net_sync = true;
      net_iface = "";

      # Sonstiges
      clock_format = "%X";
      base_10_sizes = false;
      log_level = "WARNING";
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
    };
  };
}
