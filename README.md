> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/daily-food-chose-assistant/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# Daily Food Chose Assistant

Daily Food Chose Assistant is a application that user can get restaurant options on daily bases, app fetches the users location according to his location gets the restaurants around him. Then offer a restaurant to user. .
# Preview

<div>    
  <img src="screenshots/ss_1.png" width="24%">
  <img src="screenshots/ss_2.png" width="24%">
  <img src="screenshots/ss_3.png" width="24%">
  <img src="screenshots/ss_4.png" width="24%">
</div> 

# Use Cases

Users can use this on daily, when someone need to decide a food option but he doesn't want to waste time about it.

# Technology
## Stack
  - **Languages**: ArkTS, ARKUI
  - **Frameworks**: HarmonyOS SDK 5.1.0(18)
  - **Tools**: DevEco Studio Vers 5.1.0.842
  - **Libraries**: 
      - @kit.ArkUI 
      - @kit.BackgroundTasksKit 
      - @kit.MapKit 
      - @kit.NotificationKit 
      - @kit.BasicServicesKit
      - @kit.AbilityKit 
      - @kit.ArkData
      - @kit.InputKit
      - @kit.SensorServiceKit
## Required Permissions
  - `ohos.permission.INTERNET`
  - `ohos.permission.APPROXIMATELY_LOCATION`
  - `ohos.permission.ACCELEROMETER`
  - `ohos.permission.VIBRATE`

      

# Directory Structure

````
├───AppScope
│   └───resources
│       └───base
│           ├───element
│           └───media
├───entry
│   └───src
│       ├───main
│       │   ├───ets
│       │   │   ├───model
│       │   │   │    └───RestaurantModel
│       │   │   ├───pages 
│       │   │   │   ├───HomePage
│       │   │   │   ├───SplashPage
│       │   │   ├───utils
│       │   │   │   └───BackgroundTaskUtils
│       │   │   │   └───LocationService
│       │   │   │   └───Logger
│       │   │   │   └───MapUtils
│       │   │   │   └───NotificationManager
│       │   │   │   └───PermissionManager
│       │   │   │   └───PreferencesUtils
│       │   └───resources
│       │       ├───base
│       │       │   ├───element
│       │       │   ├───media
│       │       │   └───profile
````

# Constraints and Restrictions
## Suported Devices

- Huawei Watch 5

# LICENSE

DailyFoodChoseAssistant is distributed under the terms of the MIT License.
See the [LICENSE](/LICENSE) for more information.

