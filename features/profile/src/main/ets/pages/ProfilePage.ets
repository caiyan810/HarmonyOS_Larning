@Builder
export function ProfilePageBuilder(){
  ProfilePage()
}

@Component
@Entry
struct ProfilePage {
  @State message: string = "ProfilePage"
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