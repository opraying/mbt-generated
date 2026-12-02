// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for PlatformBrowser. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type Blob

///|
/// Combined services provided by `@effect/platform-browser/BrowserCrypto`.
///
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserCrypto

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserStreamFromEventListenerDocumentElem

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserStreamFromEventListenerWindowElem

///|
/// Combined services provided by `@effect/platform-browser/BrowserWorker`.
///
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserWorker

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserWorkerRunnerMakeOut

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserWorkerRunnerPort

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserWorkerRunnerSelf

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type BrowserWorkerSpawn

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type ClipboardImpl

///|
/// Construct a `ClipboardImpl` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ClipboardImpl`.
pub fn ClipboardImpl::make(
  read~ : @Effect.Effect[ClipboardItems, ClipboardError, @Effect.NoEnv],
  read_string~ : @Effect.Effect[String, ClipboardError, @Effect.NoEnv],
  write~ : (ClipboardItems) -> @Effect.Effect[
    Unit,
    ClipboardError,
    @Effect.NoEnv,
  ],
  write_string~ : (String) -> @Effect.Effect[
    Unit,
    ClipboardError,
    @Effect.NoEnv,
  ],
) -> ClipboardImpl {
  ffi_make_clipboard_impl(
    @ffi.js(read),
    @ffi.js(read_string),
    fn(_fx) { @ffi.js(write(_fx.cast())) },
    fn(_fx) { @ffi.js(write_string(_fx.cast())) },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type ClipboardItems

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type Event

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type GeolocationPosition

///|
/// Read the `timestamp` field of `GeolocationPosition`.
///
/// - **Extension**: Generated data-record field getter for `@effect/platform-browser/Geolocation.Geolocation.getCurrentPosition` (`timestamp: number`).
pub fn GeolocationPosition::timestamp(self : GeolocationPosition) -> Double {
  ffi_get_geolocation_position_timestamp(self)
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IDBObjectStore

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IDBTransaction

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbImpl

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbQueryBuilder

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbQueryBuilderT0

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbTable

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbTableOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type IndexedDbTransactionListener

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type InitialVersion

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type PermissionsQueryResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBrowser`.
#external
pub type Transaction
