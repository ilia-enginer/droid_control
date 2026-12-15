TEMPLATE = app
TARGET = droid_stick
APP_DISPLAY_NAME = Droid Stick

CONFIG += qml_debug

ANDROID_VERSION_NAME = "1.1.5"      #версия в apk
ANDROID_TARGET_SDK_VERSION = 31
#DEFINES += VERSION=\\\"$$ANDROID_VERSION_NAME\\\"   #версия в windows так не работает
#DEFINES += INSERT_VERSION_CODE = 2 ??? хз как присвоить. требуется для плей маркета
DEFINES += QT_MESSAGELOGCONTEXT \
           INSERT_VERSION_NAME=\\\"$$ANDROID_VERSION_NAME\\\" \
           APP_VERSION_NAME=\\\"$$ANDROID_VERSION_NAME\\\" \
           APP_TARGET_SDK=$$ANDROID_TARGET_SDK_VERSION     \
           APP_TARGET_NAME=\\\"$$TARGET\\\" \
           "APP_DISPLAY_NAME=\"\\\"$$APP_DISPLAY_NAME\\\"\""

QT += quick charts qml quickcontrols2 bluetooth core positioning widgets core-private network gui concurrent serialport quick3d #androidextras

win32 {
    RC_FILE += file.rc
    OTHER_FILES += file.rc
}

SOURCES += \
    source/Pylt/communication/rx_commandsPylt.cpp \
    source/Pylt/communication/tx_commandsPylt.cpp \
    source/Pylt/pylt_settings.cpp \
    source/Shar/display_working/chartcontroller.cpp \
    source/Shar/display_working/clipboardhelper.cpp \
    source/communication/crc.cpp \
    source/Shar/communication/rx_commands.cpp \
    source/communication/packing.cpp \
    source/communication/unpacking.cpp \
    source/Shar/communication/tx_commands.cpp \
    source/Shar/display_working/commun_display.cpp \
    source/Shar/info/info.cpp \
    source/main/appmanager.cpp \
    source/main/feedbackhelper.cpp \
    source/main/notificationclient.cpp \
    source/main/settings.cpp \
    source/communication/serialComPort/mainSerialPort.cpp \
    source/communication/serialComPort/settingsdialog.cpp \
    source/update/appversion.cpp \
    source/communication/device/device.cpp \
    source/communication/device/deviceinfo.cpp \
    source/main/main.cpp \
    source/main/mainmodel.cpp \
    source/update/updateapp.cpp \
    source/update/updatehex.cpp

RESOURCES += \
    Resurs.qrc \
    pages/main/DeviceSelection.qml \
    pages/main/ApkSettings.qml \
    pages/shar/MainPageShar.qml \
    pages/shar/Firmware_update.qml \
    pages/shar/Information.qml \
    pages/main/Main.qml \
    pages/main/Key.qml \
    pages/main/UpdateDialogPage.qml \
    pages/main/DeviceScanerPage.qml \
    pages/main/SenderPage.qml \
    pages/shar/SettingFootPage.qml \
    pages/shar/ServicePage.qml \
    pages/main/ScrollablePage.qml \
    qtquickcontrols2.conf \
    icons/gallery/index.theme \
    icons/gallery/20x20/back.png \
    icons/gallery/20x20/drawer.png \
    icons/gallery/20x20/menu.png \
    icons/gallery/20x20@2/back.png \
    icons/gallery/20x20@2/drawer.png \
    icons/gallery/20x20@2/menu.png \
    icons/gallery/20x20@3/back.png \
    icons/gallery/20x20@3/drawer.png \
    icons/gallery/20x20@3/menu.png \
    icons/gallery/20x20@4/back.png \
    icons/gallery/20x20@4/drawer.png \
    icons/gallery/20x20@4/menu.png \
    images/play_store_512.png \
    images/arrow.png \
    images/arrow@2x.png \
    images/arrow@3x.png \
    images/arrow@4x.png \
    images/arrows.png \
    images/arrows@2x.png \
    images/arrows@3x.png \
    images/arrows@4x.png \
    images/qt-logo.png \
    images/qt-logo@2x.png \
    images/qt-logo@3x.png \
    images/qt-logo@4x.png \
    pages/main/ToolBar.qml \
    +Material/ToolBar.qml \
    images/bluetooth-512.png \
    pages/shar/joystick/Joystick.qml \
    pages/shar/joystick/ChartController.qml \
    pages/shar/joystick/finger.png \
    pages/shar/joystick/background.png \
    pages/shar/joystick/back.png \
    pages/main/AboutPage.qml \
    pages/main/UpdateAppPage.qml \
    pages/shar/Update_Hex.qml \
    pages/shar/SettingsPageShar.qml \
    pages/main/MainView.qml \
    pages/main/RobotRoom.qml \
    pages/pylt/MainPagePylt.qml \
    pages/pylt/joystick/Joystick.qml \
    pages/pylt/joystick/stick/Stick.qml \
    pages/pylt/joystick/stick/finger.png \
    pages/pylt/joystick/stick/background.png \
    pages/pylt/joystick/Settings_Pylt.qml

target.path = $$[QT_INSTALL_EXAMPLES]/quickcontrols2/gallery
#target.path = $$[QT_INSTALL_EXAMPLES]/corelib/platform/androidnotifier
INSTALLS += target

DISTFILES += \
    android/res/drawable/logo.png \
    android/res/drawable/logo_land.png \
    android/res/drawable/logo_port.png \
    android/res/drawable/splashscreen.xml \
    android/res/drawable/splashscreen_land.xml \
    android/res/drawable/splashscreen_port.xml \
    android/res/layout/activity_feedback.xml \
    android/src/org/qtproject/example/FeedbackActivity.java \
    file.rc \
    file.rc \
    android/src/org/qtproject/example/NotificationClient.java \
    android/src/org/qtproject/example/QtAndroidService.java \
    android/src/org/qtproject/example/KeepAliveService.java \
    android/src/org/qtproject/example/InstallAPK.java \
    icons/logo.ico \
    pages/main/DeviceSelection.qml \
    pages/main/Main.qml \
    pages/main/Key.qml \
    pages/main/ApkSettings.qml \
    pages/main/MainView.qml \
    pages/main/RobotRoom.qml \
    pages/pylt/MainPagePylt.qml \
    pages/pylt/joystick/Joystick.qml \
    pages/pylt/joystick/Settings_Pylt.qml \
    pages/pylt/joystick/stick/Stick.qml \
    pages/shar/Firmware_update.qml \
    pages/shar/Information.qml \
    pages/main/UpdateAppPage.qml \
    pages/shar/MainPageShar.qml \
    pages/shar/SettingsPageShar.qml \
    pages/shar/Update_Hex.qml \
    android/AndroidManifest.xml \
    android/build.gradle \
    android/gradle.properties \
    android/gradle/wrapper/gradle-wrapper.jar \
    android/gradle/wrapper/gradle-wrapper.properties \
    android/gradlew \
    android/gradlew.bat \
    android/res/drawable-hdpi/icon.png \
    android/res/drawable-ldpi/icon.png \
    android/res/drawable-mdpi/icon.png \
    android/res/drawable-xhdpi/icon.png \
    android/res/drawable-xxhdpi/icon.png \
    android/res/drawable-xxxhdpi/icon.png \
    android/res/values/libs.xml \
    android/res/xml/provider_paths.xml \
    pages/shar/SettingFootPage.qml \
    pages/shar/joystick/ChartController.qml


HEADERS += \
    source/Pylt/communication/rx_commandsPylt.h \
    source/Pylt/communication/tx_commandsPylt.h \
    source/Pylt/pylt_settings.h \
    source/Shar/display_working/chartcontroller.h \
    source/Shar/display_working/clipboardhelper.h \
    source/communication/crc.h \
    source/Shar/communication/rx_commands.h \
    source/communication/packing.h \
    source/communication/unpacking.h \
    source/Shar/communication/tx_commands.h \
    source/Shar/display_working/commun_display.h \
    source/Shar/info/info.h \
    source/main/appmanager.h \
    source/main/feedbackhelper.h \
    source/main/notificationclient.h \
    source/main/settings.h \
    source/communication/serialComPort/mainSerialPort.h \
    source/communication/serialComPort/settingsdialog.h \
    source/update/appversion.h \
    source/communication/device/device.h \
    source/communication/device/deviceinfo.h \
    source/main/mainmodel.h \
    source/update/updateapp.h \
    source/update/updatehex.h

#RESOURCES += qml.qrc

FORMS += \
    forms/settingsdialog.ui


contains(ANDROID_TARGET_ARCH,armeabi-v7a) {
    OTHER_FILES = \
    $$PWD/android/src/org/qtproject/example/InstallAPK.java
    $$PWD/android/res/xml/provider_paths.xml
    $$PWD/android/res/drawable/splashscreen.xml
    $$PWD/android/res/drawable/splashscreen_land.xml
    $$PWD/android/res/drawable/splashscreen_port.xml
    $$PWD/android/res/layout/activity_feedback.xml
    $$PWD/android/src/org/qtproject/example/QtAndroidService.java
    $$PWD/android/src/org/qtproject/example/NotificationClient.java
    $$PWD/android/src/org/qtproject/example/KeepAliveService.java
    $$PWD/android/src/org/qtproject/example/FeedbackActivity.java

    ANDROID_PACKAGE_SOURCE_DIR = \
        $$PWD/android
 }

contains(ANDROID_TARGET_ARCH,armeabi-v7a) {
    ANDROID_EXTRA_LIBS = \
        $$PWD/armeabi-v7a/libcrypto_1_1.so\
        $$PWD/armeabi-v7a/libssl_1_1.so
 }



