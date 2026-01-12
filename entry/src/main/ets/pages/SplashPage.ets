// SplashPage.ets
import { common } from '@kit.AbilityKit'

@Entry
@Component
struct SplashPage {
  @State scaleNumber: number = 0.5
  @State opacityNumber: number = 0
  @State textOpacity: number = 0
  @State rotation: number = 0
  pathStack: NavPathStack = new NavPathStack()
  private context = this.getUIContext();

  aboutToAppear() {
    // Start the splash animation sequence
    this.startSplashAnimation()
  }

  startSplashAnimation() {
    // Step 1: Logo scale and fade in animation
    this.context.animateTo({
      duration: 800,
      curve: Curve.EaseOut
    }, () => {
      this.scaleNumber = 1
      this.opacityNumber = 1
    })

    // Step 2: Text fade in animation with delay
    setTimeout(() => {
      this.context.animateTo({
        duration: 600,
        curve: Curve.EaseIn
      }, () => {
        this.textOpacity = 1
      })
    }, 400)

    // Step 3: Rotation and bounce effect
    setTimeout(() => {
      this.context.animateTo({
        duration: 400,
        curve: Curve.EaseOut
      }, () => {
        this.rotation = 360
      })
    }, 800)

    // Step 4: Navigate to main page after 2 seconds
    setTimeout(() => {
      this.pathStack.pushPathByName('HomePage', null)
    }, 2000)
  }

  build() {
    Navigation(this.pathStack) {
      Column() {
        // App Logo/Icon with animations
        Column() {
          Image($r('app.media.startIcon'))
            .width(120)
            .height(120)
            .scale({ x: this.scaleNumber, y: this.scaleNumber })
            .opacity(this.opacityNumber)
            .margin({ top: 20 })
            .rotate({ x: 0, y: 0, z: 1, angle: this.rotation })

          // Animated circles around the logo
          Stack() {
            Circle({ width: 140, height: 140 })
              .fill(Color.White)
              .opacity(0.1)
              .scale({ x: this.scaleNumber * 1.2, y: this.scaleNumber * 1.2 })

            Circle({ width: 160, height: 160 })
              .fill(Color.White)
              .opacity(0.05)
              .scale({ x: this.scaleNumber * 1.4, y: this.scaleNumber * 1.4 })
          }
          .margin({ top: 10 })
        }
        .margin({ bottom: 40 })

        // App Name with fade animation
        Text($r('app.string.app_name'))
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .opacity(this.textOpacity)
          .margin({ bottom: 10 })

        // Tagline with staggered animation
        Text('Your Smart Food Companion')
          .fontSize(16)
          .fontColor(Color.White)
          .opacity(this.textOpacity)
          .margin({ bottom: 30 })

        // Loading indicator
        LoadingProgress()
          .color(Color.White)
          .width(40)
          .height(40)
          .opacity(this.textOpacity)

      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.primary'))
      .backgroundBlurStyle(BlurStyle.Thin)
    }
    .hideNavBar(true)
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.primary'))
    .backgroundBlurStyle(BlurStyle.Thin)

  }
}