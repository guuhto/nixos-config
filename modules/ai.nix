{ ... }:
{
  services.ollama = {
    enable = true;
    loadModels = [ "gemma4:e2b" "gpt-oss:20b" ];
    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "1";
      # Agents like Hermes send ~13k tokens of tools before the first message;
      # the 4k default can't hold that.
      OLLAMA_CONTEXT_LENGTH = "32768";
    };
  };

  systemd.services.ollama.serviceConfig = {
    MemoryMax = "12G";
    MemorySwapMax = "2G";
    Restart = "on-failure";
    RestartSec = 5;
  };
}
