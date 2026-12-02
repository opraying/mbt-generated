// Generated layer environments by scripts/gen-ui.mjs for UiHtml. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `Host`, `@Ui.Renderer`.
#warnings("-struct_never_constructed")
pub struct BrowserHostProvided {
  host : @Effect.Provided[Host]
  renderer : @Effect.Provided[@Ui.Renderer]
}

///|
pub impl HasHost for BrowserHostProvided with fn host_cap(self) {
  self.host
}

///|
pub impl @Ui.HasRenderer for BrowserHostProvided with fn renderer_cap(self) {
  self.renderer
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Ui.Router`, `@Ui.Push`, `@Ui.Replace`, `@Ui.PatchSearch`, `@Ui.Back`, `@Ui.Forward`, `@Ui.Load`, `@Ui.Retry`.
#warnings("-struct_never_constructed")
pub struct BrowserRouterProvided {
  router : @Effect.Provided[@Ui.Router]
  push : @Effect.Provided[@Ui.Push]
  replace : @Effect.Provided[@Ui.Replace]
  patch_search : @Effect.Provided[@Ui.PatchSearch]
  back : @Effect.Provided[@Ui.Back]
  forward : @Effect.Provided[@Ui.Forward]
  load : @Effect.Provided[@Ui.Load]
  retry : @Effect.Provided[@Ui.Retry]
}

///|
pub impl @Ui.HasRouter for BrowserRouterProvided with fn router_cap(self) {
  self.router
}

///|
pub impl @Ui.HasPush for BrowserRouterProvided with fn push_cap(self) {
  self.push
}

///|
pub impl @Ui.HasReplace for BrowserRouterProvided with fn replace_cap(self) {
  self.replace
}

///|
pub impl @Ui.HasPatchSearch for BrowserRouterProvided with fn patch_search_cap(
  self,
) {
  self.patch_search
}

///|
pub impl @Ui.HasBack for BrowserRouterProvided with fn back_cap(self) {
  self.back
}

///|
pub impl @Ui.HasForward for BrowserRouterProvided with fn forward_cap(self) {
  self.forward
}

///|
pub impl @Ui.HasLoad for BrowserRouterProvided with fn load_cap(self) {
  self.load
}

///|
pub impl @Ui.HasRetry for BrowserRouterProvided with fn retry_cap(self) {
  self.retry
}
