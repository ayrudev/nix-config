{ ... }:
{
  services.syncthing = {
    enable = true;
    user = "ayru";
    group = "users";
    dataDir = "/home/ayru";
    configDir = "/home/ayru/.config/syncthing";
    openDefaultPorts = true;
    settings = {
      devices = {
        "orion" = { id = "HGO5KSA-2NGTL3D-DW33TIH-RDJSVUL-2QXR2ZH-7HHCZT3-WFIUQTS-KOUXMQ4"; };
      };
      folders = {
        "Archival" = {
          id = "erud2-9qqdw";
          path = "/home/ayru/Documents/Archival";
          devices = [ "orion" ];
          type = "sendreceive";
        };
        "Backups" = {
          id = "zakxt-tqn9b";
          path = "/home/ayru/Documents/Backups";
          devices = [ "orion" ];
          type = "sendreceive";
        };
        "Books" = {
          id = "4qdng-dctjp";
          path = "/home/ayru/Documents/Books";
          devices = [ "orion" ];
          type = "sendreceive";
        };
        "Notes" = {
          id = "drfau-xxwuc";
          path = "/home/ayru/Documents/Notes";
          devices = [ "orion" ];
          type = "sendreceive";
        };
        "Projects" = {
          id = "w5f6i-acgbx";
          path = "/home/ayru/Projects";
          devices = [ "orion" ];
          type = "sendreceive";
        };
      };
    };
  };
}
