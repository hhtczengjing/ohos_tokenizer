```typescript
import { Tokenizer } from '@devzeng/tokenizer';

// 初始化
Tokenizer.init(getContext(this));

// 分词
const words = Tokenizer.cut('小明硕士毕业于中国科学院计算所，后在日本京都大学深造');
console.log(`分词结果: ${ JSON.stringify(words) }`);
```