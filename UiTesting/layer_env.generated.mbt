// Generated layer environments by scripts/gen-ui.mjs for UiTesting. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Ui.Renderer`, `TestHost`.
#warnings("-struct_never_constructed")
pub struct TestHostProvided {
  renderer : @Effect.Provided[@Ui.Renderer]
  test_host : @Effect.Provided[TestHost]
}

///|
pub impl @Ui.HasRenderer for TestHostProvided with fn renderer_cap(self) {
  self.renderer
}

///|
pub impl HasTestHost for TestHostProvided with fn test_host_cap(self) {
  self.test_host
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Ui.Cache`, `TestQuery`.
#warnings("-struct_never_constructed")
pub struct TestQueryProvided {
  cache : @Effect.Provided[@Ui.Cache]
  test_query : @Effect.Provided[TestQuery]
}

///|
pub impl @Ui.HasCache for TestQueryProvided with fn cache_cap(self) {
  self.cache
}

///|
pub impl HasTestQuery for TestQueryProvided with fn test_query_cap(self) {
  self.test_query
}
