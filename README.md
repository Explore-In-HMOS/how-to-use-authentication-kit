> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-use-authentication-kit/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Use Authentication Kit

This project is a simple example that demonstrates how to integrate authentication functions (Pin) into the application using the HarmonyOS Authentication Kit.

# Preview
<div> 
 <img src="screenshots/ss1.png" width="25%">
 <img src="screenshots/ss2.png" width="25%"> 
</div>

# Use Cases

A simple application that shows how users can add authentication (login with PIN) to their watch applications.

# Tech Stack
Languages: ArkTS
Frameworks: HarmonyOS SDK 5.0.4(16)
Tools: DevEco Studio Vers 5.1.0.842
Libraries: @kit.ArkUI, @kit.Authentication

# Directory Structure

```
│
├───ets
│   ├───entryability
│   │       EntryAbility.ets
│   ├───entrybackupability
│   │       EntryBackupAbility.ets
│   └───pages
│           Index.ets
└───resources
    ├───base
    │   ├───element
    │   │       color.json
    │   │       float.json
    │   │       string.json
    │   │
    │   ├───media
    │   │       background.png
    │   │       foreground.png
    │   │       layered_image.json
    │   │       startIcon.png
    │   │
    │   └───profile
    │           backup_config.json
    │           main_pages.json
    ├───dark
    │   └───element
    │           color.json
    └───rawfile
   
```

# Constraints and Restrictions
## Suported Devices
Huawei Watch 5

# License

AuthenticationKitCodelab is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
