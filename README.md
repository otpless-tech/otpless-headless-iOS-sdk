# OTPLESS iOS Headless SDK

> [!IMPORTANT]
> **This SDK has moved to [otpless-headless-iOS-sdk-release](https://github.com/otpless-tech/otpless-headless-iOS-sdk-release).** It is the same SDK, and your code does not change. New versions will be published there.
>
> To switch in Xcode: **Package Dependencies** → remove `otpless-headless-iOS-sdk` → add `https://github.com/otpless-tech/otpless-headless-iOS-sdk-release` → add the same products to your target (`OtplessBM`, and `OtplessBMFacebook` / `OtplessBMGoogle` if you use them).

The OTPLESS iOS Headless SDK lets you add passwordless authentication (OTP, magic link, WhatsApp, silent network authentication, social logins and passkeys) to your iOS app with your own user interface.

The SDK is distributed as a prebuilt, static binary (`OtplessBM.xcframework`).

For the full integration guide, see the [OTPLESS iOS Headless SDK documentation](https://otpless.com/docs/frontend-sdks/app-sdks/ios/new/headless/headless).

## Requirements

- **iOS 15.0** or later
- **Xcode 26.6** or later

## Installation

### Swift Package Manager

1. In Xcode, choose **File > Add Package Dependencies…**
2. Enter the repository URL:

   ```
   https://github.com/otpless-tech/otpless-headless-iOS-sdk
   ```

3. Choose **Exact Version** `4.0.1` (or **Up to Next Major Version** from `4.0.1`).
4. Add the products your app needs:

   | Product | Add it when |
   |---|---|
   | `OtplessBM` | always (the SDK) |
   | `OtplessBMFacebook` | you use native Facebook login (brings in the Facebook SDK) |
   | `OtplessBMGoogle` | you use native Google sign-in (brings in Google Sign-In) |

### CocoaPods

OtplessBM 4.x is available through Swift Package Manager only. Apps using CocoaPods stay on 3.1.1.

## Integration

1. **Configure `Info.plist`**

   ```xml
   <key>CFBundleURLTypes</key>
   <array>
       <dict>
           <key>CFBundleURLSchemes</key>
           <array>
               <string>otpless.YOUR_APP_ID_IN_LOWERCASE</string>
           </array>
           <key>CFBundleTypeRole</key>
           <string>Editor</string>
           <key>CFBundleURLName</key>
           <string>otpless</string>
       </dict>
   </array>
   <key>LSApplicationQueriesSchemes</key>
   <array>
       <string>whatsapp</string>
       <string>otpless</string>
       <string>gootpless</string>
       <string>com.otpless.ios.app.otpless</string>
       <string>googlegmail</string>
   </array>
   ```

   Replace `YOUR_APP_ID_IN_LOWERCASE` with your App ID from the OTPLESS dashboard, in lowercase.

2. **Handle the redirect** in your `AppDelegate`:

   ```swift
   func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
       if Otpless.shared.isOtplessDeeplink(url: url) {
           Task(priority: .userInitiated) {
               await Otpless.shared.handleDeeplink(url)
           }
       }
       return true
   }
   ```

3. **Initialise the SDK** and set the response delegate:

   ```swift
   import OtplessBM

   class YourViewController: UIViewController, OtplessResponseDelegate {
       override func viewDidLoad() {
           super.viewDidLoad()
           Otpless.shared.initialise(withAppId: "YOUR_APP_ID", vc: self)
           Otpless.shared.setResponseDelegate(self)
       }

       func onResponse(_ response: OtplessResponse) {
           // Handle the authentication response
       }
   }
   ```

   Replace `YOUR_APP_ID` with your App ID from the OTPLESS dashboard.

See the [documentation](https://otpless.com/docs/frontend-sdks/app-sdks/ios/new/headless/headless) for starting authentication, the response types, and the Facebook / Google setup.

## Facebook and Google login

Native Facebook login and Google sign-in are optional add-ons: add the `OtplessBMFacebook` and/or `OtplessBMGoogle` products. Native login also needs Facebook / Google enabled for your app in the OTPLESS dashboard. Without the add-on or that setting, the login uses the web flow instead.

## SIM binding

SMS SIM binding runs inside the normal `start(withRequest:)` flow when it's enabled for your app; the iOS 27 SIM check is available through `checkSimBinding()` and related APIs. See [SIM_BINDING.md](SIM_BINDING.md).

## Changelog

See [CHANGELOG.md](CHANGELOG.md).

## License

See [LICENSE](LICENSE).
