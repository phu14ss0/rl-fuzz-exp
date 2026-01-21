# Number of containers to run in parallel.
MAX_CONTAINER_NUM = 4

# Memory limitation (in GB) for each container.
MEM_PER_CONTAINER = 2

# Each line represents <program, seed format, cmdline argument>
TARGETS = [
    ("tiff_read_rgba_fuzzer","tiff", "@@"),
    ("nm","elf", "-C @@"),
    ("objdump","elf", "-D @@"),
    ("readelf","elf", "-a @@"),
    ("strip","elf", "@@ -o /tmp/trash"),
    ("xml2_read_fuzzer","xml", "@@"),
    ("libpng_read_fuzzer","png","@@"),
    ("djpeg", "jpeg", "@@"),
    ("mp42aac", "mp4", "@@ 1"),
    ("swftophp", "swf", "@@"),
    ("idlc", "idl", "@@"),
]
