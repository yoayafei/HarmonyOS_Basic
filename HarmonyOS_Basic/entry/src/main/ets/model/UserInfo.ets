// export interface UserInfo {
//   id: number
//   name: string
//   age: number
//   avatar: Resource
//   email?: string  //加？表示可选字段
//   active: boolean
//   content: string
// }



/**
 * UserInfo.ets
 * 简要描述：用户信息数据模型
 * 作者：moqi
 * 日期：2025/9/9
 */
export interface UserInfo {
  id: number   //用户id，唯一标识
  name: string
  age: number
  avatar: Resource
  email?: string //可选字段
  active: boolean
}