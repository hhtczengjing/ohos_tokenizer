#include "napi/native_api.h"
#include "tokenizer.h"
#include "napi_utils.h"

static napi_value napi_jieba_init(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1] = {nullptr};
    NAPI_CALL(napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    std::string path = NValueToString(env, args[0]);
    std::string dicPath = path + "/jieba.dict.utf8";
    std::string hmmPath = path + "/hmm_model.utf8";
    std::string userDictPath = path + "/user.dict.utf8";
    bool ret = JiebaInit(dicPath, hmmPath, userDictPath);
    
    return BoolToNValue(env, ret);
}

static napi_value napi_jieba_cut(napi_env env, napi_callback_info info) {
    size_t argc = 1;
    napi_value args[1] = {nullptr};
    NAPI_CALL(napi_get_cb_info(env, info, &argc, args, nullptr, nullptr));
    
    std::string sentence = NValueToString(env, args[0]);
    std::vector<std::string> words;
    JiebaCut(sentence, words);
    
    return StringArrayToNValue(env, words);
}

EXTERN_C_START
static napi_value Init(napi_env env, napi_value exports)
{
    napi_property_descriptor desc[] = {
        { "init", nullptr, napi_jieba_init, nullptr, nullptr, nullptr, napi_default, nullptr },
        { "cut", nullptr, napi_jieba_cut, nullptr, nullptr, nullptr, napi_default, nullptr }
    };
    napi_define_properties(env, exports, sizeof(desc) / sizeof(desc[0]), desc);
    return exports;
}
EXTERN_C_END

static napi_module demoModule = {
    .nm_version = 1,
    .nm_flags = 0,
    .nm_filename = nullptr,
    .nm_register_func = Init,
    .nm_modname = "tokenizer",
    .nm_priv = ((void*)0),
    .reserved = { 0 },
};

extern "C" __attribute__((constructor)) void RegisterTokenizerModule(void)
{
    napi_module_register(&demoModule);
}
