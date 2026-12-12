class apb_agent extends uvm_agent;
  `uvm_component_utils(apb_agent)

  apb_agent_cfg cfg;
  virtual apb_if vif;

  //uvm_sequencer #(uvm_sequence_item) sequencer_h;
  apb_driver    driver_h;
  apb_monitor   monitor_h;

  function new(string name = "apb_agent", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(apb_agent_cfg)::get(this, "", "cfg", cfg))
      `uvm_fatal("APB_AGENT_CFG", "apb_agent_cfg was not supplied to apb_agent")

    if (cfg == null)
      `uvm_fatal("APB_AGENT_CFG", "apb_agent_cfg is null")

    if (!cfg.validate())
      `uvm_fatal("APB_AGENT_CFG", "apb_agent_cfg validation failed")

    vif = cfg.vif;

    uvm_config_db#(virtual apb_if)::set(this, "monitor_h", "vif", vif);
    monitor_h = apb_monitor::type_id::create("monitor_h", this);

    if (cfg.is_active == UVM_ACTIVE) begin
      //uvm_config_db#(virtual apb_if)::set(this, "driver_h", "vif", vif);
      //sequencer_h = uvm_sequencer#(uvm_sequence_item)::type_id::create("sequencer_h", this);
      //driver_h    = apb_driver::type_id::create("driver_h", this);
    end
  endfunction : build_phase

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    //if (cfg.is_active == UVM_ACTIVE)
    //  driver_h.seq_item_port.connect(sequencer_h.seq_item_export);
  endfunction : connect_phase
endclass : apb_agent
