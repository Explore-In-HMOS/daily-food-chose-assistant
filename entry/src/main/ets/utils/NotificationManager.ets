import { notificationManager } from '@kit.NotificationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import type { common } from '@kit.AbilityKit';

export class NotificationManager {
  private static instance: NotificationManager;

  private constructor() {}

  public static getInstance(): NotificationManager {
    if (!NotificationManager.instance) {
      NotificationManager.instance = new NotificationManager();
    }
    return NotificationManager.instance;
  }

  async requestPermission(context: common.UIAbilityContext): Promise<boolean> {
    try {
      const isEnabled = await notificationManager.isNotificationEnabled();
      if (!isEnabled) {
        await notificationManager.requestEnableNotification(context);
      }
      return true;
    } catch (err) {
      const error = err as BusinessError;
      return false;
    }
  }

  publishSimpleNotification(title: string, text: string, additional: string = '', id: number = 1000): void {
    const request: notificationManager.NotificationRequest = {
      id,
      content: {
        notificationContentType: notificationManager.ContentType.NOTIFICATION_CONTENT_BASIC_TEXT,
        normal: {
          title,
          text,
          additionalText: additional
        }
      }
    };

    notificationManager.publish(request, (err: BusinessError) => {
      if (err) {
      } else {
      }
    });
  }

  publishProgressNotification(progress: number, id: number = 2000): void {
    const request: notificationManager.NotificationRequest = {
      id,
      content: {
        notificationContentType: notificationManager.ContentType.NOTIFICATION_CONTENT_BASIC_TEXT,
        normal: {
          title: 'Download in progress',
          text: `Downloading... ${progress}%`,
          additionalText: ''
        }
      },
      template: {
        name: 'downloadTemplate',
        data: {
          title: 'Download Progress',
          fileName: 'file.zip',
          progressValue: progress
        }
      }
    };

    notificationManager.publish(request, (err: BusinessError) => {
      if (err) {
      } else {
      }
    });
  }

  setBadgeNumber(number: number): void {
    notificationManager.setBadgeNumber(number, (err: BusinessError) => {
      if (err) {
      } else {
      }
    });
  }

  addSlot(type: notificationManager.SlotType): void {
    notificationManager.addSlot(type, (err: BusinessError) => {
      if (err) {
      } else {
      }
    });
  }

  getSlot(type: notificationManager.SlotType): void {
    notificationManager.getSlot(type, (err: BusinessError, data: notificationManager.NotificationSlot) => {
      if (err) {
      } else {
      }
    });
  }

  removeSlot(type: notificationManager.SlotType): void {
    notificationManager.removeSlot(type, (err: BusinessError) => {
      if (err) {
      } else {
      }
    });
  }
}
