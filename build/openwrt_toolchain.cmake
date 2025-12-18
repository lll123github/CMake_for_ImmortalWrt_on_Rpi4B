# openwrt_toolchain
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR openwrt)

set(toolchain /home/linucong/immortal_build/immortalwrt-toolchain-24.10.3-bcm27xx-bcm2711_gcc-13.3.0_musl.Linux-x86_64/toolchain-aarch64_cortex-a72_gcc-13.3.0_musl)
set(openssl-dev /home/linucong/immortal_build/openssl-openssl-3.0.17/build)
set(ENV{STAGING_DIR} /home/linucong/immortal_build/immortalwrt-sdk-24.10.3-bcm27xx-bcm2711_gcc-13.3.0_musl.Linux-x86_64/staging_dir) 
# 指定交叉编译器的路径
set(CMAKE_C_COMPILER ${toolchain}/bin/aarch64-openwrt-linux-musl-gcc)
set(CMAKE_CXX_COMPILER ${toolchain}/bin/aarch64-openwrt-linux-musl-g++)
set(CMAKE_AR ${toolchain}/bin/aarch64-openwrt-linux-musl-ar)
set(CMAKE_LINKER ${toolchain}/bin/aarch64-openwrt-linux-musl-ld)
set(CMAKE_RANLIB ${toolchain}/bin/aarch64-openwrt-linux-musl-ranlib)
set(CMAKE_NM ${toolchain}/bin/aarch64-openwrt-linux-musl-nm)
set(CMAKE_OBJDUMP ${toolchain}/bin/aarch64-openwrt-linux-musl-objdump)
set(CMAKE_OBJCOPY ${toolchain}/bin/aarch64-openwrt-linux-musl-objcopy)
set(CMAKE_STRIP ${toolchain}/bin/aarch64-openwrt-linux-musl-strip)

# set(CMAKE_FIND_ROOT_PATH ${toolchain}/lib ${toolchain}/usr/lib ${toolchain}/include ${toolchain}/usr/include)
set(CMAKE_FIND_ROOT_PATH ${openssl-dev}/lib ${openssl-dev}/include)
set(CMAKE_INSTALL_RPATH "/usr/local/openssl-dev/lib64")
set(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)

# 使find_program, find_library, find_path, find_file等命令
# 先在CMAKE_FIND_ROOT_PATH中搜索
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY BOTH)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)