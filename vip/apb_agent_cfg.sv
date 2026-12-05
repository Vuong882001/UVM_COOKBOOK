// Configuration for one APB agent instance.
// The environment/test supplies the virtual interface and agent activity mode.
class apb_agent_cfg extends uvm_object;
  // APB interface connected to this agent. Virtual interfaces are not
  // registered with UVM field macros.
  virtual apb_if vif;

  // Active agents create a driver and sequencer; passive agents only monitor.
  uvm_active_passive_enum is_active = UVM_ACTIVE;

  `uvm_object_utils_begin(apb_agent_cfg)
    `uvm_field_enum(uvm_active_passive_enum, is_active, UVM_DEFAULT)
  `uvm_object_utils_end

  function new(string name = "apb_agent_cfg");
    super.new(name);
  endfunction : new

  // Validate fields needed to construct this APB agent.
  function bit validate();
    if (vif == null) begin
      `uvm_error("APB_CFG", "vif was not provided")
      return 1'b0;
    end

    if ((is_active != UVM_ACTIVE) && (is_active != UVM_PASSIVE)) begin
      `uvm_error("APB_CFG", "is_active must be UVM_ACTIVE or UVM_PASSIVE")
      return 1'b0;
    end

    return 1'b1;
  endfunction : validate
endclass : apb_agent_cfg
