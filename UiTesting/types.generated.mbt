// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiTesting. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Args

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Child

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type ChildFailure

///|
/// Read the `path` field of `ChildFailure`.
///
/// - **Upstream**: `effect/ui/testing/TestHost.ChildFailure.path`
/// - **TS Signature**: `path: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestHost#ChildFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestHost.ts#L443
pub fn ChildFailure::path(self : ChildFailure) -> String {
  ffi_get_child_failure_path(self)
}

///|
/// Read the `in` field of `ChildFailure`.
///
/// - **Upstream**: `effect/ui/testing/TestHost.ChildFailure.in`
/// - **TS Signature**: `in: FailedIn`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestHost#ChildFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestHost.ts#L991
pub fn ChildFailure::in_(self : ChildFailure) -> String {
  ffi_get_child_failure_in_(self)
}

///|
/// Read the `cause` field of `ChildFailure`.
///
/// - **Upstream**: `effect/ui/testing/TestHost.ChildFailure.cause`
/// - **TS Signature**: `cause: Cause<unknown>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestHost#ChildFailure
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestHost.ts#L992
pub fn ChildFailure::cause(self : ChildFailure) -> @Effect.CauseRaw {
  ffi_get_child_failure_cause(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type ChildTarget

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Clock

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Fetch

///|
/// Read the `query` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.query`
/// - **TS Signature**: `query: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L67
pub fn Fetch::query(self : Fetch) -> String {
  ffi_get_fetch_query(self)
}

///|
/// Read the `logKey` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.logKey`
/// - **TS Signature**: `logKey: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L68
pub fn Fetch::log_key(self : Fetch) -> String {
  ffi_get_fetch_log_key(self)
}

///|
/// Read the `trigger` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.trigger`
/// - **TS Signature**: `trigger: Trigger`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L69
pub fn Fetch::trigger(self : Fetch) -> String {
  ffi_get_fetch_trigger(self)
}

///|
/// Read the `restart` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.restart`
/// - **TS Signature**: `restart: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L70
pub fn Fetch::restart(self : Fetch) -> Bool {
  @ffi.ffi_to_bool(ffi_get_fetch_restart(self))
}

///|
/// Read the `stored` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.stored`
/// - **TS Signature**: `stored: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L71
pub fn Fetch::stored(self : Fetch) -> Bool {
  @ffi.ffi_to_bool(ffi_get_fetch_stored(self))
}

///|
/// Read the `page` field of `Fetch`.
///
/// - **Upstream**: `effect/ui/testing/TestQuery.Fetch.page`
/// - **TS Signature**: `page?: number | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/testing/TestQuery#Fetch
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/testing/TestQuery.ts#L72
pub fn Fetch::page(self : Fetch) -> Double? {
  let _jo0 = ffi_get_fetch_page(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Headless

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Locator

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type LocatorAllItem

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Node

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Pending

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Play

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Props

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type ReadonlySet

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Replay

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type SceneComponent

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Steps

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type StoryEntriesItem

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type StoryRecord

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type Stub

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type TestHostExpectProblemResultItem

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type TestHostMakeHostOut

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type TestHostRegisterOut

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type TestQueryExpectProblemOutItem

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type TestQueryExpectProblemResultItem

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type UiTestingAny

///|
/// Read the `_tag` field of `UiTestingAny`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/testing/TestHost.TestHost.problems` (`_tag: string`).
pub fn UiTestingAny::tag(self : UiTestingAny) -> String {
  ffi_get_ui_testing_any_tag(self)
}

///|
/// Read the `message` field of `UiTestingAny`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/testing/TestHost.TestHost.problems` (`message: string`).
pub fn UiTestingAny::message(self : UiTestingAny) -> String {
  ffi_get_ui_testing_any_message(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type UiTestingFailure

///|
/// - **Extension**: Generated opaque handle for `UiTesting`.
#external
pub type UiTestingTestRoot
