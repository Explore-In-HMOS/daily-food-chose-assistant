import { BusinessError } from '@kit.BasicServicesKit'
import { KeyCode } from '@kit.InputKit';
import IndexViewModel from '../viewmodel/IndexViewModel'
import PermissionManager, { PermissionResult, PermissionType } from '../utils/PermissionManager'
import { common } from '@kit.AbilityKit'
import { vibrator } from '@kit.SensorServiceKit';
import Logger from '../utils/Logger';
import PreferencesUtils from '../utils/PreferencesUtils';
import { NotificationManager } from '../utils/NotificationManager';
import BackgroundTaskUtils from '../utils/BackgroundTaskUtils';


@Builder
export function HomePageBuilder() {
  Index()
}

@Entry
@ComponentV2
struct Index {
  private context = this.getUIContext().getHostContext() as common.UIAbilityContext;

  @Param viewModel: IndexViewModel = new IndexViewModel(this.context)
  private pref: PreferencesUtils = new PreferencesUtils(this.context)
  private backgroundTaskUtils: BackgroundTaskUtils = new BackgroundTaskUtils()
  @Local showAcceptAnimation: boolean = false
  @Local showRejectAnimation: boolean = false
  pathStack: NavPathStack = new NavPathStack()

  aboutToAppear() {
    this.getUIContext().getFocusController().activate(true, false)
    NotificationManager.getInstance().requestPermission(this.context)
    this.backgroundTaskUtils.createReminder(this.context)

    if (PermissionManager.getInstance().checkPermission(PermissionType.LOCATION) === PermissionResult.Granted) {
      this.viewModel.fetchData()
    }
    else {
      PermissionManager.getInstance().requestPermission(PermissionType.LOCATION, this.context )
    }
    this.viewModel.fetchData()
  }

  aboutToDisappear(): void {
    this.getUIContext().getFocusController().activate(false)
  }

  build() {
    NavDestination() {

      Scroll() {
        Column() {
          Text($r('app.string.app_name'))
            .fontSize(13)
            .fontColor(Color.White)
            .fontWeight(FontWeight.Bold)
            .margin({ top: 20, bottom: 10 })

          Text(this.viewModel.currentPlace )
            .fontColor(Color.White)
            .fontSize(11)
            .margin({ bottom: 20 })

          // Recommendation with animation
          Stack() {
            Text(this.viewModel.selectedPlace)
              .fontSize(13)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.secondary'))
              .textAlign(TextAlign.Center)
              .margin({ bottom: 30, left: 20, right: 20 })
              .height(80)

            if (this.showAcceptAnimation) {
              Text($r('app.string.accept_icon'))
                .fontSize(30)
                .fontColor($r('app.color.secondary'))
                .opacity(0.8)
                .margin({ top: 20 })
            }

            if (this.showRejectAnimation) {
              Text($r('app.string.deny_icon'))
                .fontSize(30)
                .fontColor($r('app.color.secondary'))
                .opacity(0.8)
                .margin({ top: 20 })
            }
          }
          .height(50)

          // Accept/Reject buttons
          Row() {
            Button($r('app.string.button_accept'))
              .onClick(() => this.onAcceptRecommendation())
              .width(80)
              .height(40)
              .margin({ right: 10 })
              .foregroundColor(($r('app.color.primary')))
              .backgroundColor($r('app.color.secondary'))
              .type(ButtonType.Capsule)

            Button($r('app.string.button_try'))
              .onClick(() => this.tryAnother())
              .foregroundColor($r('app.color.primary'))
              .backgroundColor($r('app.color.secondary'))
              .width(80)
              .height(40)
              .type(ButtonType.Capsule)
          }
          .margin({ bottom: 30 })


        }
      }
      .width('100%')
      .height('100%')
      .padding(20)
      .focusable(true)
      .defaultFocus(true)
      .backgroundColor($r('app.color.primary'))
      .onKeyEvent((event) => {
        Logger.info(':::KeyCode:'+ event.type)
        if ((event.keyCode === KeyCode.KEYCODE_ENTER) && (event.type === KeyType.Down)) {
          Logger.info('::::: dot')
          this.vibrate({
            type: 'time',
            duration: 500
          })

          this.showAcceptAnimation = true
          return true
        } else if ((event.keyCode === KeyCode.KEYCODE_TAB) && (event.type === KeyType.Down)) {
          Logger.info('::::: dash')
          this.vibrate({
            type: 'time',
            duration: 500
          })
          this.showRejectAnimation = true
          this.tryAnother()
          return true
        } else {
          return false
        }
      })
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }

  onAcceptRecommendation(): void {
    this.pref.write('selection', this.viewModel.selectedPlace)
    this.showAcceptAnimation = true
  }

  tryAnother(): void {
    this.pref.write('selection', '')
    this.viewModel.fetchData()
    this.showAcceptAnimation = false
  }

  vibrate(vibratorSettings: vibrator.VibrateEffect) {
    vibrator.startVibration(vibratorSettings, {
      id: 0,
      usage: 'alarm'
    }, (error: BusinessError) => {
      if (error) {
        Logger.error(`Failed to start vibration. Code: ${error.code}, message: ${error.message}`);
        return;
      }
      Logger.info('Succeed in starting vibration');
    });
  }
}