// Generated layer environments by scripts/gen-ui.mjs for UiHtmlTesting. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@UiHtml.Host`, `TestHtmlHost`.
#warnings("-struct_never_constructed")
pub struct TestHtmlHostProvided {
  host : @Effect.Provided[@UiHtml.Host]
  test_html_host : @Effect.Provided[TestHtmlHost]
}

///|
pub impl @UiHtml.HasHost for TestHtmlHostProvided with fn host_cap(self) {
  self.host
}

///|
pub impl HasTestHtmlHost for TestHtmlHostProvided with fn test_html_host_cap(
  self,
) {
  self.test_html_host
}
