cmake_minimum_required(VERSION 3.16)

set(PROJECT_NAME "MCClone")
set(PROJECT_VERSION "1.0.0")
project(${PROJECT_NAME} VERSION ${PROJECT_VERSION} LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# MSYS2 MinGW include ve lib path
include_directories(
  C:/msys64/mingw64/include/SDL2
  C:/msys64/mingw64/include/GL
  C:/msys64/mingw64/include
)

link_directories(
  C:/msys64/mingw64/lib
)

add_executable(${PROJECT_NAME}
  src/main.cpp
)

target_link_libraries(${PROJECT_NAME} PRIVATE
  mingw32
  SDL2main
  SDL2
  glew32
  opengl32
  glu32
)
