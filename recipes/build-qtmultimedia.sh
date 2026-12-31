#!/bin/sh
# qtmultimedia 6.8.2-2: rebuild against qtbase 6.8.2-4 (the point of this
# revision), plus one source fix required to compile at all.
#
# FIX 1: FFmpeg 9 API break. FFmpeg removed AV_CODEC_CAP_SUBFRAMES
# (deprecated 2023-05-15, dropped with FF_API_SUBFRAMES in the Feb 2025
# cleanup), so stock 6.8.2 fails to compile qffmpegcodecstorage.cpp against
# the installed libavcodec headers. Guard the entry exactly the way upstream
# already guards its two neighbours in the same table (AV_CODEC_CAP_OTHER_THREADS
# and AV_CODEC_CAP_ENCODER_FLUSH); this is a debug-label table, so dropping
# the label when the flag does not exist is behaviour-preserving.
#
# FIX 2: gstreamer OFF. The original 6.8.2 payload shipped only the ffmpeg
# backend plugin (zero gstreamermediaplugin entries in its file list), because
# gstreamer dev headers were not present when it was built. They are present
# now, so cmake would silently add a second backend. Leaving it on would
# invalidate the A/B test this rebuild exists to run: Qt could pick gstreamer
# and the crash would vanish for the wrong reason.
set -e

FFMPEG_CAP_H=$(ls /usr/include/libavcodec/*.h 2>/dev/null)
CODEC_STORAGE=src/plugins/multimedia/ffmpeg/qffmpegcodecstorage.cpp

# Only patch when the macro really is gone, so the script stays a no-op on
# toolchains whose FFmpeg still provides it (and is safe to re-run).
if ! grep -qs 'AV_CODEC_CAP_SUBFRAMES' $FFMPEG_CAP_H; then
    echo "FFmpeg lacks AV_CODEC_CAP_SUBFRAMES -> guarding the debug label entry"
    grep -q '#ifdef AV_CODEC_CAP_SUBFRAMES' "$CODEC_STORAGE" || \
    sed -i 's|^\( *\){ AV_CODEC_CAP_SUBFRAMES, "SUBFRAMES" },$|\1#ifdef AV_CODEC_CAP_SUBFRAMES\n\1{ AV_CODEC_CAP_SUBFRAMES, "SUBFRAMES" },\n\1#endif|' "$CODEC_STORAGE"
    # Fail loudly rather than silently shipping a mis-patched table.
    grep -q '#ifdef AV_CODEC_CAP_SUBFRAMES' "$CODEC_STORAGE"
else
    echo "FFmpeg provides AV_CODEC_CAP_SUBFRAMES -> no patch needed"
fi

jobs=$(nproc 2>/dev/null || echo 4)
cmake -B build \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_INSTALL_LIBDIR=lib \
  -DCMAKE_BUILD_TYPE=Release \
  -DQT_BUILD_TESTS=OFF \
  -DQT_BUILD_EXAMPLES=OFF \
  -DQT_BUILD_BENCHMARKS=OFF \
  -DQT_BUILD_DOCS=OFF \
  -DBUILD_TESTING=OFF \
  -DFEATURE_gstreamer=OFF
cmake --build build -j"$jobs"
DESTDIR="$DESTDIR" cmake --install build
