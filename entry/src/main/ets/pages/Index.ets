import { Tokenizer } from '@devzeng/tokenizer';

@Extend(Text)
function headerStyle() {
  .textAlign(TextAlign.Start)
  .width('100%')
  .padding({ left: 16, right: 16 })
  .fontSize(16)
  .fontColor('#7E8388')
}

@Extend(Text)
function outputStyle() {
  .textAlign(TextAlign.Start)
  .width('100%')
  .margin({ top: 10 })
  .padding({ left: 16, right: 16 })
  .fontSize(16)
  .fontColor('#020F22')
}

@Extend(TextArea)
function inputStyle() {
  .width('100%')
  .borderRadius(0)
  .fontSize(16)
  .fontColor('#020F22')
}

const TAG = '[Index]';

@Entry
@Component
struct Index {
  @State input: string = '小明硕士毕业于中国科学院计算所，后在日本京都大学深造';
  @State output: string = '';
  @State loading: boolean = false;

  aboutToAppear(): void {
    Tokenizer.init(getContext(this))
  }

  build() {
    Column() {
      Column() {
        Text('Input: ')
          .headerStyle()

        TextArea({ text: this.input })
          .inputStyle()
          .height('25%')
          .onChange((text) => {
            this.input = text;
          })
          .margin({ top: 10 })
      }
      .margin({ top: 10 })
      .width('100%')
      .padding({ left: 10, right: 10 })

      Button('分词')
        .fontSize(16)
        .fontWeight(FontWeight.Regular)
        .backgroundColor('#344F9C')
        .width('80%')
        .margin({ top: 10 })
        .onClick(() => {
          this.cut()
        })

      if (this.output) {
        Column() {
          Text('Output')
            .headerStyle()

          Text(`${this.output}`)
            .outputStyle()
        }
        .margin({ top: 20 })
        .justifyContent(FlexAlign.Start)
        .alignItems(HorizontalAlign.Start)
      }
    }
    .justifyContent(FlexAlign.Start)
    .alignItems(HorizontalAlign.Center)
    .expandSafeArea([SafeAreaType.SYSTEM, SafeAreaType.KEYBOARD])
    .height('100%')
    .width('100%')
  }

  private cut() {
    const words = Tokenizer.cut(this.input);
    this.output = JSON.stringify(words);
  }
}