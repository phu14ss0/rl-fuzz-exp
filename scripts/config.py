# Number of containers to run in parallel.
MAX_CONTAINER_NUM = 4

# Memory limitation (in GB) for each container.
MEM_PER_CONTAINER = 2

# Each line represents <program, seed format, cmdline argument>
TARGETS = [
    ("jhead", "jpeg", "@@"),
    ("tiff_read_rgba_fuzzer","tiff", "@@"),
    ("file","testfile", "-m /workspace/magic @@"),
    ("nm","elf", "-C @@"),
    ("objdump","elf", "-D @@"),
    ("readelf","elf", "-a @@"),
    ("strip","elf", "@@ -o /tmp/trash"),
    ("xml2_read_fuzzer","xml", "@@"),
    ("libpng_read_fuzzer","png","@@"),
    ("djpeg", "jpeg", "@@"),
]
