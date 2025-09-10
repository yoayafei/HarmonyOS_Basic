// @Component
// @Preview
// export  struct MyInfo{
//   @Prop name: string = '张三'
//   @Prop title: string = "个人信息卡片"
//
//   build() {
//     Column({space: 10}) {
//      Text(this.title)
//
//       Row() {
//        Text("头像：")
//         Image('https://gips2.baidu.com/it/u=3623265543,223740510&fm=3074&app=3074&f=PNG?w=2048&h=2048')
//           .width(80)
//           .height(80)
//           .borderRadius(40)// 圆形
//           .objectFit(ImageFit.Cover)
//       }
//
//       Text("我的名字是："+this.name)
//     }
//   }
// }


// @Component  // 类似Vue的组件定义
// struct UserCard {
//   @Prop username: string = '' // 类似Vue的props
//   @State isOnline: boolean = false // 类似Vue的data
//
//   build() {
//     // 类似Vue的template
//     Row() {
//       Image($r('app.media.avatar'))
//         .width(50)
//         .height(50)
//
//       Column() {
//         Text(this.username)
//           .fontSize(16)
//           .fontWeight(FontWeight.Bold)
//
//         Text(this.isOnline ? '在线' : '离线')
//           .fontSize(12)
//           .fontColor(this.isOnline ? Color.Green : Color.Gray)
//       }
//       .alignItems(HorizontalAlign.Start)
//       .margin({ left: 10 })
//     }
//     .padding(15)
//     .backgroundColor(Color.White)
//     .borderRadius(8)
//   }
// }


import { UserInfo } from "../model/UserInfo"

/**
 * UserCard.ets
 * 简要描述：用户信息卡片组件
 * 作者：moqi
 * 日期：2025/9/9
 */
@Component
export struct UserCard {
  @Prop userInfo: UserInfo = {
    id: 1,
    name: '默认用户',
    age: 18,
    avatar: $r('app.media.avatar'),
    email: 'default@qq.com',
    active: true
  }

  build() {
    Row({ space: 10 }) {
      Image(this.userInfo.avatar)
        .width(80)
        .height(80)
        .borderRadius(40)

      Column({ space: 8 }) {
        Text(`姓名：${this.userInfo.name}`)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)

        Text(`年龄：${this.userInfo.age}`)
          .fontSize(18)

        if (this.userInfo.email) {
          Text(`邮箱：${this.userInfo.email}`)
            .fontSize(18)
            .fontColor('#3366cc') // 可点击视觉
            .decoration({ type: TextDecorationType.Underline })
            .onClick(() => {
              // 模拟点击事件
              console.log('点击了邮箱：', this.userInfo.email)
            })
        }

        Text(`状态：${this.userInfo.active ? '正常' : '禁用'}`)
          .fontSize(18)
          .fontColor(this.userInfo.active ? '#3698a0' : '#999')
      }
    }
  }
}
