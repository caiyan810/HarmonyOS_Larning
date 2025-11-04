import { CoursePageBuilder } from 'course';
import { HomePageBuilder } from 'home';
import { LearnPageBuilder } from 'learn';
import { ProfilePageBuilder } from 'profile';
import { TabListItem } from '../types/Types';

const TAG: string = 'MainPageVM';

@ObservedV2
export class MainPageVM {
  @Trace curIndex: number = 0;
  public tabList: TabListItem[] = [
    {
      label: '首页',
      icon: $r('app.media.ic_memo'),
      selectedIcon: $r('app.media.ic_memo_filled'),
      component: wrapBuilder(HomePageBuilder),
    },
    {
      label: '课程',
      icon: $r('app.media.ic_category'),
      selectedIcon: $r('app.media.ic_category_filled'),
      component: wrapBuilder(CoursePageBuilder),
    },
    {
      label: '学习',
      icon: $r('app.media.ic_settings'),
      selectedIcon: $r('app.media.ic_settings_filled'),
      component: wrapBuilder(LearnPageBuilder),
    },
    {
      label: '我的',
      icon: $r('app.media.ic_all'),
      selectedIcon: $r('app.media.ic_add'),
      component: wrapBuilder(ProfilePageBuilder),
    },
  ];
  private static _instance: MainPageVM;

  public static get instance() {
    if (!MainPageVM._instance) {
      MainPageVM._instance = new MainPageVM();
    }
    return MainPageVM._instance;
  }
}
