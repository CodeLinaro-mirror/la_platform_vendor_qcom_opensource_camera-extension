LOCAL_PATH:= $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE_TAGS := optional
ifneq ($(strip $(SOONG_CONFIG_qticamera_apk)),true)
LOCAL_STATIC_JAVA_LIBRARIES += android-support-v7-recyclerview
LOCAL_SRC_FILES := $(call all-java-files-under)
LOCAL_RESOURCE_DIR += $(LOCAL_PATH)/res
LOCAL_PACKAGE_NAME := CamExtension
LOCAL_VENDOR_MODULE := true
LOCAL_PRIVILEGED_MODULE := true
#LOCAL_PRIVATE_PLATFORM_APIS:=true
LOCAL_SDK_VERSION := current
LOCAL_RENDERSCRIPT_TARGET_API := 23
LOCAL_JNI_SHARED_LIBRARIES := libjni_fdfeature
include $(BUILD_PACKAGE)
endif
include $(call all-makefiles-under, $(LOCAL_PATH))