//! See [docs](https://ziglang.org/learn/build-system/)

const std = @import("std");

/// # Usage
/// ```sh
/// zig build run                   # debug (slow)
/// zig build run -Doptimize=fast   # optimized (fast)
/// ```
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe = b.addExecutable(.{
        .name = "bubble_sort",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    b.installArtifact(exe);
    const run_exe = b.addRunArtifact(exe);

    const run_step = b.step("run", "Run the executable");
    run_step.dependOn(&run_exe.step);
}
