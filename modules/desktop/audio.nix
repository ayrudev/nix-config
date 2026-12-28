{ ... }:
{
  # PipeWire, also answering for ALSA and PulseAudio programs
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
}
