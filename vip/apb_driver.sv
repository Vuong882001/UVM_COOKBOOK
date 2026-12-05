// APB driver skeleton. Transaction handling will be added later.
class apb_driver extends uvm_driver #(uvm_sequence_item);
  `uvm_component_utils(apb_driver)

  virtual apb_if vif;

  function new(string name = "apb_driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction : new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual apb_if)::get(this, "", "vif", vif))
      `uvm_fatal("APB_DRV", "APB virtual interface was not configured")
  endfunction : build_phase

  task run_phase(uvm_phase phase);
    `uvm_info("APB_DRV", "APB driver skeleton started", UVM_LOW)
  endtask : run_phase

  protected task drive_idle();
    vif.driver_cb.psel    <= 1'b0;
    vif.driver_cb.penable <= 1'b0;
    vif.driver_cb.pwrite  <= 1'b0;
    vif.driver_cb.paddr   <= '0;
    vif.driver_cb.pwdata  <= '0;
  endtask : drive_idle
endclass : apb_driver
