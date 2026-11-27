# Number of containers to run in parallel.
MAX_CONTAINER_NUM = 4

# Memory limitation (in GB) for each container.
MEM_PER_CONTAINER = 2

# Each line represents <program, seed format, cmdline argument, input file>
TARGETS = [
    ("nm","elf", "-C input", "input"),
    ("objdump","elf", "-D input", "input"),
    ("readelf","elf", "-a input", "input"),
    ("strip","elf", "input -o /tmp/trash", "input"),
]
