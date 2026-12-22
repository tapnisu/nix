{...}: {
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;

    user = "tapnisu";
    group = "users";
    dataDir = "/home/tapnisu";
    configDir = "/home/tapnisu/.config/syncthing";

    settings = {
      devices = {
        "Tapnisu Desktop" = {id = "WBSZNDP-U435JLL-S7EFJVC-6EONZ3T-FHI5BGE-VX3Q3CX-BHQ2W6Y-VY2ECAB";};
        "Tapnisu Laptop" = {id = "XE5RPQS-KUNJALJ-XJUXGYI-WZDPWEJ-XH4QKVJ-EQH6KRX-VPLIBBV-5P2OWQQ";};
        "Tapnisu Laptop NixOS" = {id = "U6NKQLP-RH3BKAD-2TZIUXC-3HNMK45-RSYQRYL-2AILKYI-W5NBYFC-5BINTA4";};
        "Tapnisu PhoneWave" = {id = "6NM7XYU-UHWI23M-Y5CAGDE-WMXLF2E-ZMN5RCW-ECQ2DT6-UD4G4TF-LTQAKQI";};
        "Kohaku" = {id = "N6D4XN5-4SFUGUD-CSOVG67-QJNIDTZ-PIUZIWV-JNHTJE2-AOSNFOG-6NBTEAK";};
      };
      gui.user = "tapnisu";
      options.urAccepted = -1; # dumb pop up
    };
  };
}
