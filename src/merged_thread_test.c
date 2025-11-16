#include "merged_thread_test.h"

typedef void (*dartVoiceEndedCallback_t)(int);
void (*dartVoiceEndedCallback)(int) = NULL;

FFI_PLUGIN_EXPORT void init() {
    dartVoiceEndedCallback = NULL;
}

FFI_PLUGIN_EXPORT void voiceEndedCallback()
{
    if (dartVoiceEndedCallback == NULL)
        return;
    dartVoiceEndedCallback(456);
}

FFI_PLUGIN_EXPORT void setDartEventCallback(dartVoiceEndedCallback_t voice_ended_callback)
{
    dartVoiceEndedCallback = voice_ended_callback;
}

FFI_PLUGIN_EXPORT void callCallback()
{
    voiceEndedCallback();
}