import { common } from '@kit.AbilityKit'
import { AppStorageMap, PreferenceUtil, RouterMap, RouterModule } from 'basic'

@Builder
export function PrivacyPolicyPageBuilder() {
  PrivacyPolicyPage()
}

@Entry
@Component
struct PrivacyPolicyPage {
  // 添加页面加载状态
  @State isLoading: boolean = true

  aboutToAppear(): void {
    // 模拟内容加载
    setTimeout(() => {
      this.isLoading = false
    }, 500)
  }

  build() {
    NavDestination() {
      if (this.isLoading) {
        // 加载状态
        Column() {
          Progress({ value: -1 })
            .width(50)
            .height(50)
            .color(Color.Blue)
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      } else {
        Scroll() {
          Column() {
            // 隐私政策标题
            Text('隐私政策')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 20, bottom: 20 })

            // 隐私政策内容 - 这里添加您的实际内容
            Text('在此处添加您的隐私政策详细内容...')
              .fontSize(16)
              .margin({ bottom: 20 })

            // 更多内容...

            // 按钮区域
            Row({ space: 12 }) {
              Button('取消')
                .layoutWeight(1)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#E84026')
                .backgroundColor('#FFFFFF')
                .borderRadius(8)
                .onClick(() => {
                  let context: common.UIAbilityContext = getContext(this) as common.UIAbilityContext;
                  context.terminateSelf();
                })

              Button('同意')
                .layoutWeight(1)
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor('#FFFFFF')
                .backgroundColor('#007DFF')
                .borderRadius(8)
                .onClick(() => {
                  // 保存用户同意状态
                  PreferenceUtil.getInstance().put(AppStorageMap.PRIVACY_POLICY_KEY, '1');

                  // 清空路由栈并跳转到主页

                  RouterModule.replace(RouterMap.MAIN_PAGE);
                })
            }
            .width('100%')
            .padding(20)
          }
          .width('100%')
          .padding(20)
        }
        .scrollBar(BarState.Off)
      }
    }
    .title('隐私政策')
    .backgroundColor(Color.White) // 添加背景色避免白屏
  }
}