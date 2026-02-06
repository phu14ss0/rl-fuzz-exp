# Number of containers to run in parallel.
MAX_CONTAINER_NUM = 4

# Memory limitation (in GB) for each container.
MEM_PER_CONTAINER = 2

# Each line represents <program, seed format, cmdline argument, input file>
TARGETS = [
    ("tiff_read_rgba_fuzzer","tiff", "input.tif", "input.tif"),
    ("nm","elf", "-C input", "input"),
    ("objdump","elf", "-D input", "input"),
    ("readelf","elf", "-a input", "input"),
    ("strip","elf", "input -o /tmp/trash", "input"),
    ("cxxfilt", "empty", "", ""),
    ("xml2_read_fuzzer","xml", "input.xml", "input.xml"),
    ("libpng_read_fuzzer","png","input.png", "input.png"),
    ("djpeg", "jpeg", "input.jpg", "input.jpg"),
    ("mp42aac", "mp4", "input.mp4 /tmp/trash", "input.mp4"),
    ("swftophp", "swf", "input.swf", "input.swf"),
    ("idlc", "idl", "input.idl", "input.idl"),
    ("wavpack", "wav", "-y input.wav", "input.wav"),
    ("tcpdump","pcap","-r input.pcap", "input.pcap"),
    ("nasm", "asm", "-f elf64 -o /tmp/out.o input.asm", "input.asm"),
    ("tic", "src", "input.src", "input.src"),
    ("infotocap", "dat", "input.dat", "input.dat"),
    ("captoinfo", "tc", "input.tc", "input.tc")
]
