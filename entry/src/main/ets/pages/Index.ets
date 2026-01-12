import { userAuth } from '@kit.UserAuthenticationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';

let challenge = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8]);
let authType = userAuth.UserAuthType.FACE;
let authTrustLevel = userAuth.AuthTrustLevel.ATL1;

@Entry
@Component
struct Index {


  aboutToAppear(): void {
    try {
      userAuth.getAvailableStatus(userAuth.UserAuthType.PIN, userAuth.AuthTrustLevel.ATL3);

    } catch (error) {
      const err: BusinessError = error as BusinessError;

    }
  }

  build() {

    Swiper() {
      Column() {
        Text('Authentication Guide Example 1 ').onClick(() => {
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16; // Generate a 16-byte random number.
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            // Set authentication parameters.
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN, userAuth.UserAuthType.FACE],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity'
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);

            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {

                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });

            userAuthInstance.start();

          } catch (error) {
            const err: BusinessError = error as BusinessError;

          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text('Authentication Guide Example 2').onClick(() => {
          try {
            let reuseUnlockResult: userAuth.ReuseUnlockResult = {
              reuseMode: userAuth.ReuseMode.AUTH_TYPE_RELEVANT,
              reuseDuration: userAuth.MAX_ALLOWABLE_REUSE_DURATION
            }
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
              reuseUnlockResult: reuseUnlockResult
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity'
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);

            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {

                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });

            userAuthInstance.start();

          } catch (error) {
            const err: BusinessError = error as BusinessError;

          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text('Authentication Guide Example 3').onClick(() => {
          let reuseUnlockResult: userAuth.ReuseUnlockResult = {
            reuseMode: userAuth.ReuseMode.CALLER_IRRELEVANT_AUTH_TYPE_RELEVANT,
            reuseDuration: userAuth.MAX_ALLOWABLE_REUSE_DURATION
          }
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
              reuseUnlockResult: reuseUnlockResult
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity'
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);

            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {

                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });

            userAuthInstance.start();

          } catch (error) {
            const err: BusinessError = error as BusinessError;

          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text('Authentication Guide Example 4').onClick(() => {
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3
            };
            const widgetParam: userAuth.WidgetParam = {
              title: 'Enter password',
              uiContext: this.getUIContext().getHostContext()
            };
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);

            // The authentication result is returned by onResult() only
            // after the authentication is started by start() of UserAuthInstance.
            userAuthInstance.on('result', {
              onResult(result) {

              }
            });
            userAuthInstance.start()

          } catch (error) {
            const err: BusinessError = error as BusinessError;

          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
    }
    .displayArrow({
      showBackground: true,
      isSidebarMiddle: true,
      backgroundSize: 24,
      backgroundColor: Color.White,
      arrowSize: 18,
      arrowColor: Color.Blue
    }, false)
  }
}
