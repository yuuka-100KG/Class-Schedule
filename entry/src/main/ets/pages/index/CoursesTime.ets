@Preview
@Entry
@Component
export struct CoursesTime {
  @State courseNumList: number[] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];

  build() {
    Flex({
      direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceEvenly,
      alignItems: ItemAlign.Center
    }) {
      ForEach(this.courseNumList, (item: number, index: number) => {
        Text(`${item}`)
          .fontSize(9)
          .fontColor('#7cba23')

      },
        (item: string) => item)
    }
    .padding(0)
    .backgroundColor('#d2e6b3')
    .margin({ top: 0 })
    .width(30)
    .height('100%')
  }
}