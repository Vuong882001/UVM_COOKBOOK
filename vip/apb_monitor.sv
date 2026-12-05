// APB monitor skeleton. Transaction construction and sampling will be added later.
class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)

  virtual apb_if vif;

  function new(string name = "apb_monitor", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif))
      `uvm_fatal("APB_MON", "APB virtual interface was not configured")
  endfunction : build_phase

  task run_phase(uvm_phase phase);
    `uvm_info("APB_MON", "APB monitor skeleton started", UVM_LOW)
  endtask : run_phase
endclass : apb_monitor
