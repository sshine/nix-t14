# Kokoro-82M offline text-to-speech. The package and module live in the
# kokoro-speak skill; this only imports the flake-parts module. Change the
# defaults here if this machine should speak with a different voice:
#
#   flake.kokoro-tts = {
#     voice = "af_heart";
#     speed = 1.0;
#   };
{ inputs, ... }:
{
  imports = [ inputs.kokoro-speak.flakeModules.default ];
}
