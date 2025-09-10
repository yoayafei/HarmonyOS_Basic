@Component
@Preview
export struct MyButton{
  @Prop name: string = '主要按钮'

  build() {
    Row({space: 10}) {
      Button(this.name)
        .type(ButtonType.Normal)
        .backgroundColor('#fff83737')
    }
  }
}