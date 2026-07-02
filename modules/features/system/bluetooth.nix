_:
let
  bluetoothModule = _: {
    hardware.bluetooth = {
      enable = true;
      # Liga o adaptador automaticamente no boot.
      powerOnBoot = true;
      settings.General = {
        # Habilita recursos experimentais do BlueZ, entre eles o reporte de
        # nivel de bateria dos dispositivos (usado pelo widget do DMS).
        Experimental = true;
      };
    };
  };
in
{
  flake.nixosModules.bluetooth = bluetoothModule;
}
