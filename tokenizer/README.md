# ohos_tokenizer

Tokenizer based on cppjieba for HarmonyOS.

基于 [yanyiwu/cppjieba](https://github.com/yanyiwu/cppjieba) 实现

## 安装

```shell
ohpm i @devzeng/tokenizer
```

OpenHarmony ohpm 环境配置等更多内容，请参考[如何安装 OpenHarmony ohpm 包](https://ohpm.openharmony.cn/#/cn/help/downloadandinstall)

## 使用

```typescript
import { Tokenizer } from '@devzeng/tokenizer';

// 初始化
Tokenizer.init(getContext(this));

// 分词
const words = Tokenizer.cut('小明硕士毕业于中国科学院计算所，后在日本京都大学深造');
console.log(`分词结果: ${ JSON.stringify(words) }`);
```