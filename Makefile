IVERILOG = iverilog
VVP = vvp
OUTDIR = build
TOP = tests/tb_tiny_gpu.v
RTL = \
	rtl/include/isa_defs.vh \
	rtl/device/device_control.v \
	rtl/dispatcher/dispatcher.v \
	rtl/memory/program_memory.v \
	rtl/memory/data_memory.v \
	rtl/memory/memory_controller.v \
	rtl/core/register_file.v \
	rtl/core/alu.v \
	rtl/core/pc_unit.v \
	rtl/core/thread_unit.v \
	rtl/core/scheduler.v \
	rtl/core/gpu_core.v \
	rtl/tiny_gpu_top.v

all: sim

sim:
	@mkdir -p $(OUTDIR)
	$(IVERILOG) -g2012 -Irtl/include -o $(OUTDIR)/tiny_gpu_top $(TOP) $(RTL)
	$(VVP) $(OUTDIR)/tiny_gpu_top

clean:
	rm -rf $(OUTDIR)
