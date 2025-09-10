// //导入 MyButton 组件
// import {MyButton} from '../components/MyButton'
// import {MyInfo} from '../components/UserCard'
// import {UserProfile} from '../components/UserProfile'
// import {UserList} from '../components/UserList'
// import {UserInfo} from  '../model/UserInfo'
//
// @Entry
// @Component
// struct Index {
//   @Prop isOnline: boolean = false
//
//   private users: UserInfo[] = [
//     { id: 1, name: 'yyf', age: 19, avatar: $r('app.media.background'), active: true, email: 'yyf@xx.com', content: '喜欢摄影、撸猫，正在学习 ArkTS，目标成为全栈工程师。' },
//     { id: 2, name: 'tom', age: 22, avatar: $r('app.media.background'), active: false,content: '音乐即生命，吉他排第一。周末会在 LiveHouse 做志愿者。' },
//     { id: 3, name: 'lucy', age: 20, avatar: $r('app.media.background'), active: true,content: '二次元 + 健身双担，Cosplay 赛场常驻选手，欢迎同好来扩列~' }
//   ]
//
// build() {
//   Column({space: 20}){
//     Text(this.isOnline ? "在线" : "离线")
//     // MyButton()
//     // MyInfo()
//     // UserProfile()
//     Text('用户列表').fontSize(26).margin(12)
//     UserList({ userList: this.users })
//   }
//   .width('100%')
//   .height('100%')
// }
// }



import { StateExample } from '../components/StateExample'
import { UserInfo } from '../model/UserInfo'
import {DataWatchExample} from '../components/DataWatchExample'

@Entry
@Component
struct Index {
  @Prop user: UserInfo = {
    id: 111,
    name: '张三',
    age: 28,
    avatar: $r('app.media.avatar'),
    email: 'zhangsan@qq.com',
    active: true
  }

  build() {
    Column() {
      // StateExample()
      DataWatchExample()
    }.padding(20)
  }
}