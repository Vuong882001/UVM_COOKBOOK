package vip_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Configuration classes precede the components that consume them.
  `include "spi_env_cfg.sv"
  `include "apb_agent_cfg.sv"

  `include "apb_driver.sv"
  `include "apb_monitor.sv"
  `include "apb_agent.sv"

  `include "spi_env.sv"
endpackage : vip_pkg
