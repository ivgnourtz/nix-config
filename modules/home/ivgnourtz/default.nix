{ pkgs, ... }:

{
  home.username = "ivgnourtz";
  home.homeDirectory = "/home/ivgnourtz";

  # Giữ nguyên phiên bản state khi khởi tạo Home Manager.
  home.stateVersion = "26.05";

  # Chưa chuyển ứng dụng nào ở bước này.
  home.packages = [];
}