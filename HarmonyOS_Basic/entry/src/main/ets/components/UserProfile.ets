// import {UserInfo} from "../model/UserInfo"
//
// @Component
// @Preview
// export struct UserProfile{
//   @State userInfo: UserInfo = {
//     id: 1,
//     name: 'yyf',
//     age: 19,
//     avatar: $r('app.media.background'),
//     active: true
//   }
//
//   build() {
//     Column(){
//       Image(this.userInfo.avatar)
//         .width(80).height(80).borderRadius(40)
//       Text(`姓名：${this.userInfo.name}`).fontSize(28)
//       Text(`年龄：${this.userInfo.age}`).fontSize(26)
//       if(this.userInfo.email){
//         Text(`邮箱：${this.userInfo.email}`).fontSize(26)
//       }
//
//       Button(this.userInfo.active ? '禁用用户':'启用用户')
//         .onClick(()=>{
//           this.userInfo.active = !this.userInfo.active
//         })
//     }
//   }
// }

// import { UserInfo } from '../model/UserInfo'
//
//
// @Component
// export struct UserProfile {
//   @State userInfo: UserInfo = {
//     id: 1,
//     name: 'yyf',
//     age: 19,
//     avatar: $r('app.media.background'),
//     active: true
//   }
//
//   build() {
//     Column() {
//       // 1️⃣ 头像 + 信息 左右分栏
//       Row({ space: 12 }) {
//         Image(this.userInfo.avatar)
//           .width(64)
//           .height(64)
//           .borderRadius(32)
//           .objectFit(ImageFit.Cover)
//
//         // 信息区：三条文本同一列对齐
//         Column({ space: 4 }) {
//           Row(){ Text(`姓名：${this.userInfo.name}`).itemStyle() }
//           Row(){ Text(`年龄：${this.userInfo.age}`).itemStyle() }
//           if (this.userInfo.email) {
//             Row(){ Text(`邮箱：${this.userInfo.email}`).itemStyle() }
//           }
//         }
//         .alignItems(HorizontalAlign.Start)   // 居左对齐
//         .layoutWeight(1)                     // 占满剩余宽度
//       }
//       .width('100%')
//
//       // 2️⃣ 启用 / 禁用按钮
//       Button(this.userInfo.active ? '禁用用户' : '启用用户')
//         .width('100%')
//         .height(40)
//         .borderRadius(20)
//           // 1. 颜色值
//         .backgroundColor(this.userInfo.active ? '#FF5A5F' : '#07C160')
//         .onClick(() => {
//           // 3. 用 animateTo 包一下，确保平滑
//           animateTo({ duration: 200 }, () => {
//             this.userInfo.active = !this.userInfo.active
//           })
//         })
//     }
//     .width('100%')
//     .padding(16)
//     .backgroundColor('#FFFFFF')
//     .borderRadius(16)
//     .shadow({
//       radius: 8,
//       color: 'rgba(0,0,0,0.08)',
//       offsetX: 0,
//       offsetY: 2
//     })
//   }
// }
//
// // 公共文本样式
// @Extend(Text)
// function itemStyle() {
//   .fontSize(17)
//   .fontColor('#222222')
//   .maxLines(1)
//   .textOverflow({ overflow: TextOverflow.Ellipsis })
// }



// UserProfile.ets
import { UserInfo } from '../model/UserInfo'
import { promptAction } from '@kit.ArkUI'
import pasteboard from '@ohos.pasteboard'

/* 1. 复制时要导出的结构：必须显式声明，避免 any/unknown */
interface ProfileSnapshot {
  id: number
  name: string
  age: number
  email: string
  active: boolean
  content: string
}

@Component
export struct UserProfile {
  @State clipText: string = ''
  @State userInfo: UserInfo = {
    id: 1,
    name: 'yyf',
    age: 19,
    avatar: $r('app.media.background'),
    active: true,
    content: '这里是一段非常非常非常非常非常非常非常非常非常非常非常非常非常非常非常非常长的个人简介，用来测试超出宽度后是否会自动出现省略号。'
  }

  build() {
    Column({ space: 12 }) {
      /* ===== 顶部可输入文本框 ===== */
      TextInput({ placeholder: '粘贴验证区', text: this.clipText })
        .onChange((val: string) => {
          this.clipText = val   // 双向绑定
        })
        .width('100%')
        .height(40)
        .fontSize(16)
        .fontColor('#333')
        .backgroundColor('#F5F5F5')
        .borderRadius(8)
        .padding({ left: 12, right: 12 })

      /* 头像 + 信息 */
      Row({ space: 12 }) {
        Image(this.userInfo.avatar)
          .width(64).height(64).borderRadius(32).objectFit(ImageFit.Cover)

        Column({ space: 4 }) {
          Row(){ Text(`姓名：${this.userInfo.name}`).itemStyle() }
          Row(){ Text(`年龄：${this.userInfo.age}`).itemStyle() }
          if (this.userInfo.email) {
            Row(){ Text(`邮箱：${this.userInfo.email}`).itemStyle() }
          }
          /* 个人简介（超长省略） */
          Row(){
            Text(`简介：${this.userInfo.content}`)
              .itemStyle()
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
          }
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')

      /* 启用 / 禁用 */
      Button(this.userInfo.active ? '禁用用户' : '启用用户')
        .width('100%').height(40).borderRadius(20)
        .backgroundColor(this.userInfo.active ? '#FF5A5F' : '#07C160')
        .onClick(() => {
          animateTo({ duration: 200 }, () => {
            this.userInfo.active = !this.userInfo.active
          })
        })

      /* 复制个人信息 */
      Button('复制个人信息')
        .width('100%').height(40).borderRadius(20)
        .backgroundColor('#586BFB')
        .onClick(() => {
          /* 2. 构造符合接口的实例，再序列化 */
          const data: ProfileSnapshot = {
            id: this.userInfo.id,
            name: this.userInfo.name,
            age: this.userInfo.age,
            email: this.userInfo.email ?? '',
            active: this.userInfo.active,
            content: this.userInfo.content
          }
          const text: string = JSON.stringify(this.userInfo, null, 2)
          const record: pasteboard.PasteData =
            pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, text)   // ← 正确常量

          /* 2. 写入剪贴板 */
          const helper: pasteboard.SystemPasteboard = pasteboard.getSystemPasteboard() // ← 正确接口
          helper.setData(record)

          /* 3. 提示 */
          promptAction.showToast({ message: '已复制到剪贴板', duration: 1500 })
        })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
    .borderRadius(16)
    .shadow({ radius: 8, color: 'rgba(0,0,0,0.08)', offsetX: 0, offsetY: 2 })
  }
}

/* 公共文本样式 */
@Extend(Text)
function itemStyle() {
  .fontSize(17)
  .fontColor('#222222')
  .maxLines(1)
  .textOverflow({ overflow: TextOverflow.Ellipsis })
}