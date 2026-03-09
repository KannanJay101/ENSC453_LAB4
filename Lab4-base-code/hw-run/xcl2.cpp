#include "xcl2.hpp"

namespace xcl {

std::vector<cl::Device> get_xil_devices() {
    size_t i;
    std::vector<cl::Platform> platforms;
    cl::Platform::get(&platforms);
    cl::Platform platform;
    for (i = 0; i < platforms.size(); i++) {
        platform = platforms[i];
        std::string name = platform.getInfo<CL_PLATFORM_NAME>();
        if (name == "Xilinx") {
            break;
        }
    }
    if (i == platforms.size()) {
        std::cout << "Error: Failed to find Xilinx platform" << std::endl;
        exit(EXIT_FAILURE);
    }

    std::vector<cl::Device> devices;
    platform.getDevices(CL_DEVICE_TYPE_ACCELERATOR, &devices);
    return devices;
}

std::vector<char> read_binary_file(const std::string &file_name) {
    std::ifstream ifs(file_name, std::ios::binary | std::ios::ate);
    if (!ifs) {
        std::cout << "Error: Could not open " << file_name << std::endl;
        exit(EXIT_FAILURE);
    }
    std::streamsize size = ifs.tellg();
    ifs.seekg(0, std::ios::beg);
    std::vector<char> buffer(size);
    ifs.read(buffer.data(), size);
    return buffer;
}

} // namespace xcl