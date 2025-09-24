import { userAuth } from '@kit.UserAuthenticationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';

let challenge = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8]);
let authType = userAuth.UserAuthType.FACE;
let authTrustLevel = userAuth.AuthTrustLevel.ATL1;

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  aboutToAppear(): void {
    try {
      userAuth.getAvailableStatus(userAuth.UserAuthType.PIN, userAuth.AuthTrustLevel.ATL3);
      console.info('current auth trust level is supported');
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      console.error(`current auth trust level is not supported. Code is ${err?.code}, message is ${err?.message}`);
    }
  }

  build() {

    Swiper() {
      Column() {
        Text("Authentication Guide Example 1 ").onClick(() => {
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16; // Generate a 16-byte random number.
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            // Set authentication parameters.
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN, userAuth.UserAuthType.FACE],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity',
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);
            console.info('get userAuth instance success');
            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {
                console.info(`userAuthInstance callback result: ${JSON.stringify(result)}`);
                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });
            console.info('auth on success');
            userAuthInstance.start();
            console.info('auth start success');
          } catch (error) {
            const err: BusinessError = error as BusinessError;
            console.error(`auth catch error. Code is ${err?.code}, message is ${err?.message}`);
          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text("Authentication Guide Example 2").onClick(() => {
          try {
            let reuseUnlockResult: userAuth.ReuseUnlockResult = {
              reuseMode: userAuth.ReuseMode.AUTH_TYPE_RELEVANT,
              reuseDuration: userAuth.MAX_ALLOWABLE_REUSE_DURATION,
            }
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
              reuseUnlockResult: reuseUnlockResult,
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity',
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);
            console.info('get userAuth instance success');
            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {
                console.info(`userAuthInstance callback result: ${JSON.stringify(result)}`);
                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });
            console.info('auth on success');
            userAuthInstance.start();
            console.info('auth start success');
          } catch (error) {
            const err: BusinessError = error as BusinessError;
            console.error(`auth catch error. Code is ${err?.code}, message is ${err?.message}`);
          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text("Authentication Guide Example 3").onClick(() => {
          let reuseUnlockResult: userAuth.ReuseUnlockResult = {
            reuseMode: userAuth.ReuseMode.CALLER_IRRELEVANT_AUTH_TYPE_RELEVANT,
            reuseDuration: userAuth.MAX_ALLOWABLE_REUSE_DURATION,
          }
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
              reuseUnlockResult: reuseUnlockResult,
            };
            // Set the authentication page.
            const widgetParam: userAuth.WidgetParam = {
              title: 'Verify identity',
            };
            // Obtain a UserAuthInstance object.
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);
            console.info('get userAuth instance success');
            // Subscribe to the authentication result.
            userAuthInstance.on('result', {
              onResult(result) {
                console.info(`userAuthInstance callback result: ${JSON.stringify(result)}`);
                // Unsubscribe from the authentication result if required.
                userAuthInstance.off('result');
              }
            });
            console.info('auth on success');
            userAuthInstance.start();
            console.info('auth start success');
          } catch (error) {
            const err: BusinessError = error as BusinessError;
            console.error(`auth catch error. Code is ${err?.code}, message is ${err?.message}`);
          }
        })
      }
      .height('100%')
      .width('100%').alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)

      Column() {
        Text("Authentication Guide Example 4").onClick(() => {
          try {
            const rand = cryptoFramework.createRandom();
            const len: number = 16;
            const randData: Uint8Array = rand?.generateRandomSync(len)?.data;
            const authParam: userAuth.AuthParam = {
              challenge: randData,
              authType: [userAuth.UserAuthType.PIN],
              authTrustLevel: userAuth.AuthTrustLevel.ATL3,
            };
            const widgetParam: userAuth.WidgetParam = {
              title: 'Enter password',
              uiContext: this.getUIContext().getHostContext(),
            };
            const userAuthInstance = userAuth.getUserAuthInstance(authParam, widgetParam);
            console.info('get userAuth instance success');
            // The authentication result is returned by onResult() only after the authentication is started by start() of UserAuthInstance.
            userAuthInstance.on('result', {
              onResult(result) {
                console.info(`userAuthInstance callback result = ${JSON.stringify(result)}`);
              }
            });
            userAuthInstance.start()
            console.info('auth on success');
          } catch (error) {
            const err: BusinessError = error as BusinessError;
            console.error(`auth catch error. Code is ${err?.code}, message is ${err?.message}`);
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
