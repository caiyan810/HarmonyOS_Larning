@Builder
export function LearnPageBuilder(){
  LearnPage()
}

@Component
@Entry
struct LearnPage {
  @State message: string = "LearnPage"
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