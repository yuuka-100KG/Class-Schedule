@Preview
@Entry
@Component
struct Test {
  @State message: string = 'quick start';
  build() {
    Column() {
      Text(this.message)
        .fontSize(24)
        .fontWeight(700)
        .width('100%')
        .padding({left: 16})
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#FF3377')
  }
}