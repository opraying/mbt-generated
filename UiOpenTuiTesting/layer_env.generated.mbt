// Generated layer environments by scripts/gen-ui.mjs for UiOpenTuiTesting. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@UiOpenTui.Host`, `@Ui.Renderer`.
#warnings("-struct_never_constructed")
pub struct OpenTuiTestProvided {
  host : @Effect.Provided[@UiOpenTui.Host]
  renderer : @Effect.Provided[@Ui.Renderer]
}

///|
pub impl @UiOpenTui.HasHost for OpenTuiTestProvided with fn host_cap(self) {
  self.host
}

///|
pub impl @Ui.HasRenderer for OpenTuiTestProvided with fn renderer_cap(self) {
  self.renderer
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@UiOpenTui.Host`, `TestOpenTuiEvents`, `TestOpenTuiHost`.
#warnings("-struct_never_constructed")
pub struct TestOpenTuiEventsProvided {
  host : @Effect.Provided[@UiOpenTui.Host]
  test_open_tui_events : @Effect.Provided[TestOpenTuiEvents]
  test_open_tui_host : @Effect.Provided[TestOpenTuiHost]
}

///|
pub impl @UiOpenTui.HasHost for TestOpenTuiEventsProvided with fn host_cap(self) {
  self.host
}

///|
pub impl HasTestOpenTuiEvents for TestOpenTuiEventsProvided with fn test_open_tui_events_cap(
  self,
) {
  self.test_open_tui_events
}

///|
pub impl HasTestOpenTuiHost for TestOpenTuiEventsProvided with fn test_open_tui_host_cap(
  self,
) {
  self.test_open_tui_host
}
