cmake_minimum_required(VERSION 3.24)
project(sgemm LANGUAGES CXX CUDA)

if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release CACHE STRING "" FORCE)
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CUDA_STANDARD 17)
set(CMAKE_CUDA_ARCHITECTURES 120)

find_package(CUDAToolkit REQUIRED)

# Every .cu file under src/kernels/ is one SGEMM version.
# CONFIGURE_DEPENDS makes the build notice a newly added kernel file on its own.
file(GLOB KERNEL_SOURCES CONFIGURE_DEPENDS src/kernels/*.cu)

add_executable(sgemm src/main.cu ${KERNEL_SOURCES})
target_include_directories(sgemm PRIVATE src)
target_link_libraries(sgemm PRIVATE CUDA::cublas)
