{ ... }:
{
  home.file.".npmrc".text = ''
    prefix=''${HOME}/.npm-global
  '';

  home.sessionPath = [ "$HOME/.npm-global/bin" ];
}
