# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-src")
  file(MAKE_DIRECTORY "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-src")
endif()
file(MAKE_DIRECTORY
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-build"
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix"
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/tmp"
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/src/stb-populate-stamp"
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/src"
  "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/src/stb-populate-stamp"
)

set(configSubDirs Debug)
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/src/stb-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "H:/Vulkan/MyTesting/Vulkan-Tutorial/attachments/build-vs2022/_deps/stb-subbuild/stb-populate-prefix/src/stb-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
