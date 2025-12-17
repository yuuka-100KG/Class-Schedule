@Preview
@Entry
@Component
export struct WeekList {
  private weekList: string[] = ['一', '二', '三', '四', '五', '六', '日']

  build() {
    Flex({ justifyContent:FlexAlign.SpaceAround, alignItems: ItemAlign.Center }) {
      ForEach(
        this.weekList,
        (item: string) => {
          Text(`周${item}`)
            .fontSize(9)
            .fontColor('#7cba23')
            .flexGrow(1)
            .textAlign(TextAlign.Center)
            .width(100)
            .height(30)
        },
        (item: string) => item
      )
    }
    .backgroundColor('#d2e6b3')
    .margin({ left: 30 })

  }
}














