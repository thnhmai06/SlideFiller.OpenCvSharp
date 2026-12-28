# CMake initial cache for OpenCV slim build targeting YuNet face detection.
# Modules: core, imgproc, imgcodecs, calib3d, features2d, flann, dnn, objdetect
# Used via: cmake -C cmake/opencv_build_options_yunet.cmake -S opencv ...
# Platform-specific settings (CMAKE_INSTALL_PREFIX, generator, arch) passed by workflow.

set(CMAKE_BUILD_TYPE  Release CACHE STRING "" FORCE)
set(BUILD_SHARED_LIBS OFF     CACHE BOOL   "" FORCE)
set(ENABLE_CXX11      ON      CACHE BOOL   "" FORCE)

# Module subset — includes calib3d/features2d/flann because objdetect (QR) depends on them.
# dnn is required for YuNet .onnx inference. Without ml, OpenCvSharpExtern needs NO_ML.
set(BUILD_LIST "core,imgproc,imgcodecs,calib3d,features2d,flann,dnn,objdetect" CACHE STRING "" FORCE)

# Enable DNN + bundled Protobuf (required for .onnx model loading by FaceDetectorYN)
set(BUILD_opencv_dnn ON  CACHE BOOL "" FORCE)
set(WITH_PROTOBUF    ON  CACHE BOOL "" FORCE)
set(BUILD_PROTOBUF   ON  CACHE BOOL "" FORCE)
set(Protobuf_FOUND OFF CACHE BOOL "" FORCE)
set(Protobuf_INCLUDE_DIR "" CACHE PATH "" FORCE)
set(Protobuf_LIBRARY "" CACHE FILEPATH "" FORCE)
set(Protobuf_PROTOC_EXECUTABLE "" CACHE FILEPATH "" FORCE)

# Disable unused build outputs
set(BUILD_EXAMPLES   OFF CACHE BOOL "" FORCE)
set(BUILD_DOCS       OFF CACHE BOOL "" FORCE)
set(BUILD_PERF_TESTS OFF CACHE BOOL "" FORCE)
set(BUILD_TESTS      OFF CACHE BOOL "" FORCE)
set(BUILD_JAVA       OFF CACHE BOOL "" FORCE)
set(BUILD_opencv_apps OFF CACHE BOOL "" FORCE)

# Disable unused 3rd-party integrations
set(WITH_FFMPEG    OFF CACHE BOOL "" FORCE)
set(WITH_GSTREAMER OFF CACHE BOOL "" FORCE)
set(WITH_GTK       OFF CACHE BOOL "" FORCE)
set(WITH_ADE       OFF CACHE BOOL "" FORCE)
set(WITH_TESSERACT OFF CACHE BOOL "" FORCE)
set(WITH_OPENCL    OFF CACHE BOOL "" FORCE)
set(WITH_ITT       OFF CACHE BOOL "" FORCE)
set(BUILD_ITT      OFF CACHE BOOL "" FORCE)
# Finding faces is not faster with Intel IPP, which adds more than 20 MB on x64.
set(WITH_IPP       OFF CACHE BOOL "" FORCE)

# BMP is the only format the app reads with OpenCV, and imgcodecs always has it. libvips reads the others.
# WITH_* = OFF prevents CMake from finding system libs: with libavif from Homebrew, the library loaded only on Macs that
# have it too.
set(BUILD_ZLIB ON  CACHE BOOL "" FORCE)
set(WITH_PNG   OFF CACHE BOOL "" FORCE)
set(BUILD_PNG  OFF CACHE BOOL "" FORCE)
set(WITH_JPEG  OFF CACHE BOOL "" FORCE)
set(BUILD_JPEG OFF CACHE BOOL "" FORCE)
set(WITH_TIFF  OFF CACHE BOOL "" FORCE)
set(BUILD_TIFF OFF CACHE BOOL "" FORCE)
set(WITH_WEBP  OFF CACHE BOOL "" FORCE)
set(BUILD_WEBP OFF CACHE BOOL "" FORCE)
set(WITH_OPENJPEG  OFF CACHE BOOL "" FORCE)
set(WITH_OPENEXR   OFF CACHE BOOL "" FORCE)
set(WITH_JASPER    OFF CACHE BOOL "" FORCE)
set(WITH_AVIF      OFF CACHE BOOL "" FORCE)
set(WITH_IMGCODEC_GIF       OFF CACHE BOOL "" FORCE)
set(WITH_IMGCODEC_HDR       OFF CACHE BOOL "" FORCE)
set(WITH_IMGCODEC_SUNRASTER OFF CACHE BOOL "" FORCE)
set(WITH_IMGCODEC_PXM       OFF CACHE BOOL "" FORCE)
set(WITH_IMGCODEC_PFM       OFF CACHE BOOL "" FORCE)
