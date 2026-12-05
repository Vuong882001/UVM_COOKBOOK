// UVM environment for the SPI controller.
class spi_env extends uvm_env;
  `uvm_component_utils(spi_env)

  spi_env_cfg   spi_cfg;
  apb_agent_cfg apb_cfg;
  apb_agent     apb_agent_h;

  function new(string name = "spi_env", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(spi_env_cfg)::get(this, "", "spi_cfg", spi_cfg))
      `uvm_fatal("SPI_ENV_CFG", "spi_cfg was not supplied to spi_env")

    if (spi_cfg == null)
      `uvm_fatal("SPI_ENV_CFG", "spi_cfg is null")

    if (!spi_cfg.validate())
      `uvm_fatal("SPI_ENV_CFG", "spi_cfg validation failed")

    `uvm_info("SPI_ENV_CFG",
              $sformatf("Loaded SPI environment config (APB active=%0d, SPI active=%0d, scoreboard=%0b, coverage=%0b)",
                        spi_cfg.apb_agent_active, spi_cfg.spi_agent_active,
                        spi_cfg.has_scoreboard, spi_cfg.has_coverage),
              UVM_LOW)

    if (spi_cfg.has_apb_agent) begin
      apb_cfg = apb_agent_cfg::type_id::create("apb_cfg");
      apb_cfg.vif       = spi_cfg.apb_vif;
      apb_cfg.is_active = spi_cfg.apb_agent_active;

      if (!apb_cfg.validate())
        `uvm_fatal("APB_AGENT_CFG", "APB agent configuration is invalid")

      uvm_config_db#(apb_agent_cfg)::set(this, "apb_agent_h", "cfg", apb_cfg);
      apb_agent_h = apb_agent::type_id::create("apb_agent_h", this);
    end
  endfunction : build_phase

endclass : spi_env
