class base_test extends uvm_test;
// UVM factory registration macro for the test class.
`uvm_component_utils(spi_base_test);

//Component nembers for the test class.
spi_env_cfg env_cfg;
spi_test_cfg test_cfg;
spi_env spi_env_h;

//Method to build the test class.
function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    env_cfg = spi_env_cfg::type_id::create("env_cfg");
    test_cfg = spi_test_cfg::type_id::create("test_cfg");

    if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", env_cfg.apb_vif))
        `uvm_fatal("SPI_CFG", "tb_top did not provide apb_vif")
    if (!uvm_config_db#(virtual spi_if)::get(this, "", "spi_vif", env_cfg.spi_vif))
        `uvm_fatal("SPI_CFG", "tb_top did not provide spi_vif")
    if (!uvm_config_db#(virtual irq_if)::get(this, "", "irq_vif", env_cfg.irq_vif))
        `uvm_fatal("SPI_CFG", "tb_top did not provide irq_vif")

    if (!env_cfg.validate())
        `uvm_fatal("SPI_CFG", "SPI environment configuration is invalid")

    // The spi_env instance can retrieve this as "spi_cfg" in build_phase.
    uvm_config_db#(spi_env_cfg)::set(this, "spi_env", "spi_cfg", env_cfg);
    // Tests can override test_cfg after super.build_phase(); the environment
    // receives the same object handle and can pass it to sequences.
    uvm_config_db#(spi_test_cfg)::set(this, "spi_env", "test_cfg", test_cfg);

    // Create the environment after its configuration has been published.
    spi_env_h = spi_env::type_id::create("spi_env", this);
endfunction : build_phase

extern virtual function void configure_apb_agent();
extern function new(string name = "spi_base_test", uvm_component parent = null);
extern function void report_phase(uvm_phase phase);
extern function void end_of_elaboration_phase(uvm_phase phase);
endclass : base_test

function base_test::new(string name = "base_test", uvm_component parent = null);
 super.new(name, parent);
endfunction

// This can be overloaded by extensions to this base class
function void base_test::configure_apb_agent();
 //cfg.active = UVM_ACTIVE;
 //cfg.has_functional_coverage = 0;
 //cfg.has_scoreboard = 0;
 //// SPI is on select line 0 for address range 0-18h
 //cfg.no_select_lines = 1;
 //cfg.start_address[0] = 32'h0;
 //cfg.range[0] = 32'h18;
endfunction : configure_apb_agent

function void base_test::end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    `uvm_info("TOPOLOGY", "Printing UVM component topology...", UVM_NONE)
    uvm_top.print_topology();
endfunction : end_of_elaboration_phase

function void base_test::report_phase(uvm_phase phase);

    uvm_report_server report_server;
    int error_count;
    int fatal_count;

    super.report_phase(phase);

    report_server = uvm_report_server::get_server();

    error_count = report_server.get_severity_count(UVM_ERROR);
    fatal_count = report_server.get_severity_count(UVM_FATAL);

    if ((error_count > 0) || (fatal_count > 0)) begin
        `uvm_info("TEST_RESULT",
                  $sformatf("TEST FAILED! Errors=%0d, Fatals=%0d",
                            error_count, fatal_count),
                  UVM_NONE)
    end
    else begin
        `uvm_info("TEST_RESULT",
                  "TEST PASSED!",
                  UVM_NONE)
    end

endfunction : report_phase


