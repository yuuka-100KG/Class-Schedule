// Course.ets
/**
 * 课程数据模型
 */
export interface Course {
  // 课程ID
  id: number;
  // 课程名称
  name: string;
  // 教师姓名
  teacher: string;
  // 上课地点
  location: string;
  // 星期几（1-7对应周一到周日）
  day: number;
  // 开始节数
  startSection: number;
  // 结束节数
  endSection: number;
  // 课程颜色（十六进制）
  color: string;
}