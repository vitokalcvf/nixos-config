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

    # Nos IdeaPad o driver ideapad_laptop registra o Bluetooth com soft-block de
    # rfkill ligado, entao o adaptador aparece como "sem adaptadores" no DMS ate
    # ser desbloqueado. A regra abaixo remove o soft-block sempre que o
    # dispositivo rfkill de bluetooth surge, cobrindo tanto o boot quanto o
    # recarregamento do modulo no resume.
    services.udev.extraRules = ''
      SUBSYSTEM=="rfkill", ATTR{type}=="bluetooth", ATTR{soft}="0"
    '';
  };
in
{
  flake.nixosModules.bluetooth = bluetoothModule;
}
