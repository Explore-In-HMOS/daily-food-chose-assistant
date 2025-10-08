import { common } from '@kit.AbilityKit'
import { preferences } from '@kit.ArkData';

let dataPreferences: preferences.Preferences | null = null;

export default class PreferencesUtils {
  static getPreferences() {
    throw new Error('Method not implemented.');
  }
  private context = getContext(this) as common.UIAbilityContext

  public getPreferences() {
    try {
      let options: preferences.Options = {
        name: 'myStore'
      };
      dataPreferences = preferences.getPreferencesSync(this.context, options);
      console.info('success getPreferences' + dataPreferences)

    } catch (error) {
      console.info('error  getPreferences')
      console.error('error  getPreferences')
    }
  }

  public write(key: string, value: string) {
    if (!dataPreferences) {
      this.getPreferences()
    }
    ;
    try {
      dataPreferences!!.putSync(key, value);

      dataPreferences!!.flush();
    } catch (error) {
      console.info('error  getPreferences write')
      console.error(error)
    }
  }

  public read(key: string, defValue?: string): string | undefined {
    if (!dataPreferences) {
      this.getPreferences()
    }
    ;
    let value: preferences.ValueType | undefined = undefined;
    try {
      value = dataPreferences!!.getSync(key, defValue);
      console.info('success read ' + value)

    } catch (error) {
      console.info('error  getPreferences read')
      console.error(error)
    }
    return value as string | undefined
  }
}