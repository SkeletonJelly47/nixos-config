{den, ...}: {
  den.aspects.utils = {
    viewer-apps.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kdePackages.gwenview
        kdePackages.okular
      ];
    };
    text-editor.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kdePackages.kate
      ];
    };
  };
}
