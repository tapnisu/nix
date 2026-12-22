{
  services.dae = {
    enable = true;
    config = ''
      global {
        wan_interface: auto
        auto_config_kernel_parameter: true
        log_level: info
      }

      node {
        local: 'socks5://127.0.0.1:10808'
      }

      group {
        proxy {
          policy: fixed(0)
        }
      }

      routing {
        pname(xray, sing-box) -> must_direct

        pname(vesktop, electron, .electron-wrapp) -> proxy
        fallback: direct
      }
    '';
  };
}
