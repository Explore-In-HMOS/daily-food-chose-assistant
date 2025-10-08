import workScheduler from '@ohos.resourceschedule.workScheduler';
import { reminderAgentManager } from '@kit.BackgroundTasksKit';
import Logger from './Logger';
import { BusinessError } from '@kit.BasicServicesKit';
import { common } from '@kit.AbilityKit';

export default class BackgroundTaskUtils {
  private static WORK_NAME = 'daily_food_pick';

  private reminderTitle: string = 'Mood Logger';
  private reminderContent: string = 'Select your mood';
  private reminderTime: number = 5;
  private notificationId: number = 1000;

  public createReminder(context: common.UIAbilityContext) {
    Logger.info('createReminder() started');

    const timeInSeconds = this.reminderTime;
    if (isNaN(timeInSeconds) || timeInSeconds <= 0) {
      Logger.info('Invalid time input');
      return;
    }

    if (!this.reminderTitle || !this.reminderContent) {
      Logger.info('Title or content missing');
      return;
    }

    let timerReminder: reminderAgentManager.ReminderRequestTimer = {
      reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_TIMER,
      triggerTimeInSeconds: timeInSeconds,
      title: this.reminderTitle,
      content: this.reminderContent,
      notificationId: ++this.notificationId,
      wantAgent: {
        pkgName: context.abilityInfo.bundleName,
        abilityName: 'EntryAbility',
        uri: 'pages/HomePage'
      },
      ringDuration: 3,
    };

    Logger.info(`Publishing reminder with ID: ${this.notificationId}`);

    reminderAgentManager.publishReminder(timerReminder).then((id: number) => {
      Logger.info(`Reminder published successfully with request ID: ${id}`);
      this.reminderTitle = '';
      this.reminderContent = '';
      this.reminderTime = 0;
    }).catch((err: BusinessError) => {
      Logger.info(`Failed to publish reminder: ${err.code}, ${err.message}`);
    });
  }

  static cancelAll(): void {
    try {
      workScheduler.stopAndClearWorks();
    } catch (e) {
      console.error('[BackgroundTaskUtils] cancelAll error:', e);
    }
  }
}
