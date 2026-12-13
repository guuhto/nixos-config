{ ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user.name = "guuhto";
      user.email = "gustavocorsino@protonmail.com";
      init.defaultBranch = "main";
    };
  };
}
