// Generated layer environments by scripts/gen-ui.mjs for UiOpenTui. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `Host`, `@Ui.Renderer`.
#warnings("-struct_never_constructed")
pub struct OpenTuiHostProvided {
  host : @Effect.Provided[Host]
  renderer : @Effect.Provided[@Ui.Renderer]
}

///|
pub impl HasHost for OpenTuiHostProvided with fn host_cap(self) {
  self.host
}

///|
pub impl @Ui.HasRenderer for OpenTuiHostProvided with fn renderer_cap(self) {
  self.renderer
}
