//
// Created on 2025/3/13.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#include "tokenizer.h"

cppjieba::MixSegment * globalSegmentor;

bool JiebaInit(const std::string& dictPath, const std::string& hmmPath, const std::string& userDictPath)
{
    if(globalSegmentor == NULL) {
        globalSegmentor = new cppjieba::MixSegment(dictPath, hmmPath, userDictPath);
    }
    return true;
}

void JiebaCut(const std::string& sentence, std::vector<std::string>& words)
{
    assert(globalSegmentor);
    globalSegmentor->Cut(sentence, words);
}