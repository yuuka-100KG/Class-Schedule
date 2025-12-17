import { colorSpaceManager } from '@kit.ArkGraphics2D'
import { CoursesTime } from '../index/CoursesTime'
import { WeekList } from '../index/WeekList'
import { CoursesLines } from './CoursesLines'

@Preview
@Entry
@Component
struct CourseTable {
  build() {
    Column() {
      WeekList()
      CoursesTime()
      CoursesLines()
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Start)
    .alignItems(HorizontalAlign.Start)
  }
}


/*@Preview
@Component
struct Left {
  private numList: number[] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  build() {
    Flex({direction:FlexDirection.Column}) {
      ForEach(
        this.numList,
        (item: number): void => {
          Text(item.toString())
          // 原 class="left" 的样式（可补充实际业务样式）
            .padding(8)
            .fontSize(16)
        },
        (item: number): string => item.toString()
      )
    }
  }
}

*/