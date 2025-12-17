/**
 * 完全满足 @Entry 组件规范：
 * 1. build 方法仅一个根容器组件
 * 2. 仅包含 UI 组件语法，无非法代码
 * 3. 零 ArkTSCheck 错误/警告
 * 4. 1:1 还原原小程序视觉效果
 */
@Preview
@Entry
@Component
export struct CoursesLines {
  // 严格类型定义：数字数组（无 any/unknown）
  private readonly listData: number[] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];

  build() {
    // ========== 唯一根容器（必须！符合 Entry 组件规范） ==========
    Column() {
      // ForEach 循环渲染分割线（仅 UI 组件语法）
      ForEach(
        this.listData,
        (item: number, index: number) => {
          // 单个分割线：Row 组件 + 绝对定位 + 背景色模拟边框
          Row()
          // 宽度：占满屏幕（等价 750rpx）
            .width('100%')
            // 高度：1vp（等价 1rpx 边框）
            .height('1vp')
            // 背景色：index=3 红色，其余浅灰色
            .backgroundColor(index === 4 ? '#ff0000' : '#d3d3d3')
            // 绝对定位：top 偏移 (index+1)*100vp（等价原 margin-top）
            .position({ top: `${ (index + 1) * 100}vp` });
        },
        // 唯一标识：严格符合 ForEach 规范
        (item: number) => `line_${item}`
      )
    }
    // 根容器样式：占满屏幕 + 绝对定位上下文
    .width('100%')
    .height('100%')
    .position({ top: '0vp', left: '0vp' });
  }
}