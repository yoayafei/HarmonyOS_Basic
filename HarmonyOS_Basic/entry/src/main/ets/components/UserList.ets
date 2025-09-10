import { UserInfo } from "../model/UserInfo"
import {UserProfile} from "../components/UserProfile"

@Component
export struct UserList{
  @Prop userList: UserInfo[]



  build() {
    List({ space: 12 }) {
      ForEach(this.userList, (item: UserInfo) => {
        ListItem() {
          /* 直接把当前item赋值给UserProfile的userInfo */
          UserProfile({ userInfo: item })
        }
      }, (item: UserInfo) => item.id.toString())
    }
    .width('100%')
    .padding(12)
  }
}