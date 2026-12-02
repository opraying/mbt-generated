// Generated layer environments by scripts/gen-ui.mjs for Ui. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `Router`, `Push`, `Replace`, `PatchSearch`, `Back`, `Forward`, `Load`, `Retry`.
#warnings("-struct_never_constructed")
pub struct RouterProvided {
  router : @Effect.Provided[Router]
  push : @Effect.Provided[Push]
  replace : @Effect.Provided[Replace]
  patch_search : @Effect.Provided[PatchSearch]
  back : @Effect.Provided[Back]
  forward : @Effect.Provided[Forward]
  load : @Effect.Provided[Load]
  retry : @Effect.Provided[Retry]
}

///|
pub impl HasRouter for RouterProvided with fn router_cap(self) {
  self.router
}

///|
pub impl HasPush for RouterProvided with fn push_cap(self) {
  self.push
}

///|
pub impl HasReplace for RouterProvided with fn replace_cap(self) {
  self.replace
}

///|
pub impl HasPatchSearch for RouterProvided with fn patch_search_cap(self) {
  self.patch_search
}

///|
pub impl HasBack for RouterProvided with fn back_cap(self) {
  self.back
}

///|
pub impl HasForward for RouterProvided with fn forward_cap(self) {
  self.forward
}

///|
pub impl HasLoad for RouterProvided with fn load_cap(self) {
  self.load
}

///|
pub impl HasRetry for RouterProvided with fn retry_cap(self) {
  self.retry
}
