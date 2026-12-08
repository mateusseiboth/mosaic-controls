#!/bin/sh
# QML unit tests for the controls, without a display.
cd "$(dirname "$0")/.." || exit 1
QT_QPA_PLATFORM=${QT_QPA_PLATFORM:-offscreen} QML_XHR_ALLOW_FILE_READ=1 \
    exec qmltestrunner -import qml -input tests "$@"
