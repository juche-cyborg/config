# vim tip -
# use :sort for faster sorting
# example :set number
#         :8,24 sort
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    #vesktop 
    authenticator    
    ayugram-desktop 
    cozy 
    foliate 
    fragments  
    freetube 
    gimp 
    kdePackages.kdenlive 
    komikku  
    libreoffice
    mpv 
    newsflash 
    thunderbird 
    upscaler
    wordbook 
  ];
}
