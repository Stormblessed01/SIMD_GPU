# SIMD_GPU

This project started as a hands-on way for me to learn how GPUs actually work at a low level. I wanted to move beyond high-level GPU programming and understand what happens underneath the abstractions: how threads are scheduled, how work is partitioned, how memory is accessed, and how a hardware pipeline turns instructions into computation.

I built this as a small Verilog-based GPU skeleton to explore those ideas directly. It is not meant to be a full commercial GPU implementation, but rather a practical learning project that makes the architecture of GPU-style accelerators tangible and understandable.

## Why a simple simd gpu?

I was curious about the core ideas behind GPU execution models, especially the difference between software-level parallelism and the hardware structure that supports it. The goal was to get hands-on experience with:

- thread and block organization
- instruction-driven execution
- memory access patterns
- control flow in a parallel hardware context
- the modular structure of a simple accelerator

Rather than just reading about GPUs, I wanted to build something that could be reasoned about, simulated, and expanded over time.

## What this project models

The design is a simplified GPU-inspired accelerator that captures some of the essential ideas behind modern GPU systems:

- a device-level launch flow
- thread dispatch and block scheduling
- instruction execution in a core
- register and memory interaction
- a lightweight execution pipeline for learning how accelerator hardware behaves

This is intentionally small and readable, so the focus stays on understanding the architecture rather than chasing production complexity.

## Architecture overview

The project is split into several RTL modules that mirror the flow of work through a simplified GPU-like system.

### Device layer

The device control logic accepts launch conditions and coordinates the start of execution. It is the point where external configuration such as thread count is translated into the internal execution state of the design.

### Dispatcher

The dispatcher is responsible for breaking work into manageable execution groups. In a real GPU, this is where kernel work is organized into blocks and mapped onto execution resources. This project keeps that concept compact but understandable.

### Scheduler

The scheduler advances the active thread work and manages block progression. It is one of the key parts of the execution model because it shows how a hardware system cycles through work rather than assuming all work runs at once.

### Core execution

The GPU core is where the actual thread-level computation happens. The thread unit handles instruction decoding, arithmetic, comparisons, register update, and memory operations. This is where the system starts to feel like a real execution engine, even in a simplified form.

### Memory system

The design separates the instruction stream from runtime data. Program memory holds the operation sequence, while data memory stores the values being processed. This separation is one of the basic ideas behind accelerator design and helps make the execution model easier to reason about.

## Instruction set

The project includes a simple instruction set that reflects the kind of operations a lightweight GPU-like core might execute:

- branch and conditional logic
- comparison operations
- arithmetic instructions
- memory load and store operations
- immediate value loading
- termination signaling

The register set also includes thread-specific metadata such as block index, block dimension, and thread index, which is important for understanding how each execution lane behaves in a parallel design.

## Project structure

The repository is organized in a way that keeps the system understandable:

- rtl/device: device-level control and launch logic
- rtl/dispatcher: block and work distribution logic
- rtl/memory: program and data memory modules
- rtl/core: scheduler, register file, ALU, thread execution, and core wrapper
- rtl/include: shared instruction and constant definitions
- kernels: kernel and instruction definitions
- tests: simulation and verification support

## Simulation and testing

The project is intended to be simulated with Icarus Verilog using a straightforward build flow.

### Build

To build and run the simulation:

make

This compiles the RTL and runs the included testbench, which exercises the top-level design and confirms the basic startup and execution flow.

### Testbench

The testbench is intentionally simple, but it is useful for understanding how timing and control signals interact in a hardware system. It initializes the device, triggers execution, and checks the basic flow of startup and thread scheduling.

## What I wanted to learn

This project was about learning by building, not just by reading. I wanted practical experience with:

- the structure of a simple GPU-style system
- how threads are represented and scheduled in hardware
- how execution flow is coordinated between control and memory logic
- how Verilog can model a parallel execution architecture
- how to think about accelerator designs in terms of blocks, lanes, and instructions

For me, the value of this project was not in creating a production GPU, but in making those concepts concrete enough to understand from the bottom up.

## What is simplified

This is not a full GPU implementation. It intentionally leaves out many of the details that exist in production hardware, such as:

- deep memory hierarchies
- complex cache behavior
- advanced warp scheduling
- realistic branch divergence handling
- full SIMD pipeline complexity
- large-scale throughput optimization

Those are all important, but they are not necessary for getting a clear first-hand understanding of the architectural ideas behind GPU execution.

## Why this matters

The reason I kept this project small and understandable is that it makes the fundamentals easier to grasp. Once the core concepts are visible in the hardware, it becomes much easier to appreciate how larger GPU architectures manage work, memory, and parallelism at scale.

This repository is a practical study in how a GPU-like accelerator can be built from the ground up with clear, modular hardware components.

## Future direction

This project is a foundation for further learning. Some areas I would like to explore next are:

- richer ISA support
- more realistic scheduling behavior
- deeper instruction coverage
- improved memory timing and verification
- broader support for control flow and GPU-like execution patterns

The goal is not to stop at a minimal skeleton, but to continue learning by extending the architecture in sensible, testable steps.

## Final note

This project reflects the kind of learning experience I wanted: something small enough to understand, but structured enough to reveal how GPU-style hardware actually works. It is a hands-on exploration of parallel execution, scheduling, memory access, and hardware design, built with the intention of learning by doing.

