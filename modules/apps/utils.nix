{den, ...}: {
  den.aspects.utils = {
    viewer-apps.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kdePackages.gwenview
        kdePackages.okular
      ];
      xdg.mime.defaultApplications = {
        "image/*" = "org.kde.gwenview.desktop";
        "application/pdf" = "okularApplication_pdf.desktop";
      };
    };

    text-editor.nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kdePackages.kate
      ];
      xdg.mime.addedAssociations = {
        "text/*" = "org.kde.kate.desktop";
      };
    };
  };
}
