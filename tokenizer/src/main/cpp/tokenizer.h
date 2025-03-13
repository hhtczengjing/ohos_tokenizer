//
// Created on 2025/3/13.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef OHOS_TOKENIZER_TOKENIZER_H
#define OHOS_TOKENIZER_TOKENIZER_H

#include <stdio.h>
#include "cppjieba/MixSegment.hpp"
#include <string>
#include <vector>

extern cppjieba::MixSegment * globalSegmentor;

bool JiebaInit(const std::string& dictPath, const std::string& hmmPath, const std::string& userDictPath);

void JiebaCut(const std::string& sentence, std::vector<std::string>& words);

#endif //OHOS_TOKENIZER_TOKENIZER_H
