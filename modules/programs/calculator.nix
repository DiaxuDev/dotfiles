{ pkgs, ... }:
{
  # calc is slang for calculator btw
  hj.packages = with pkgs; [
    libqalculate
    qalculate-qt
  ];

  cfg.hyprland.binds.XF86Calculator = ''hl.dsp.exec_raw("qalculate-qt")'';
}
