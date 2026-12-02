// Generated layer environments by scripts/gen-ui.mjs for UiNativeTesting. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@UiNative.Host`, `TestDevice`.
#warnings("-struct_never_constructed")
pub struct TestDeviceProvided {
  host : @Effect.Provided[@UiNative.Host]
  test_device : @Effect.Provided[TestDevice]
}

///|
pub impl @UiNative.HasHost for TestDeviceProvided with fn host_cap(self) {
  self.host
}

///|
pub impl HasTestDevice for TestDeviceProvided with fn test_device_cap(self) {
  self.test_device
}
