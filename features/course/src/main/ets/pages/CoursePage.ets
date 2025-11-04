@Builder
export function CoursePageBuilder(){
  CoursePage()
}

@Component
@Entry
struct CoursePage {
  @State message: string = "CoursePage"
  build() {
    Row() {
      Column(){
        Text(this.message)
          .fontSize('50fp')
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')
    }
    .height('100%')
  }
}