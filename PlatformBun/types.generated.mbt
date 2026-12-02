// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for PlatformBun. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type ArrayBuffer

///|
/// Combined services provided by `@effect/platform-bun/BunCrypto`.
///
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunCrypto

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunDatagramSocketOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunDnsMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunDnsOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunHttpClientOptionsHandle

///|
/// Combined services provided by `@effect/platform-bun/BunHttpServer`.
///
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunHttpServer

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunHttpServerMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunRedisF

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunRequest

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSinkOptionsHandle

///|
/// Construct a `BunSinkOptionsHandle` option/configuration handle.
///
/// - **Allowed `encoding`**: `"ascii"` | `"base64"` | `"base64url"` | `"binary"` | `"hex"` | `"latin1"` | `"ucs-2"` | `"ucs2"` | `"utf-16le"` | `"utf-8"` | `"utf16le"` | `"utf8"`
///
/// - **Extension**: Generated typed constructor for opaque handle `BunSinkOptionsHandle`.
pub fn BunSinkOptionsHandle::make(
  evaluate~ : () -> BunSinkOptionsHandleEvaluateRet,
  on_error~ : (@Schema.Unknown) -> @Schema.Unknown,
  end_on_done? : Bool,
  encoding? : String,
) -> BunSinkOptionsHandle {
  ffi_make_bun_sink_options_handle(
    fn() { @ffi.js(evaluate()) },
    fn(_fx) { @ffi.js(on_error(_fx.cast())) },
    match end_on_done {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match encoding {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSinkOptionsHandleEvaluateRet

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSocketOptions

///|
/// Construct a `BunSocketOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn BunSocketOptions::from_json(json : Json) -> BunSocketOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSocketServerMakeResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSocketServerMakeTlsResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSocketServerMakeWebSocketResult

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunSocketServerOptions

///|
/// Construct a `BunSocketServerOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `BunSocketServerOptions`.
pub fn BunSocketServerOptions::make(
  allow_half_open? : Bool,
  pause_on_connect? : Bool,
  no_delay? : Bool,
  keep_alive? : Bool,
  keep_alive_initial_delay? : Double,
  high_water_mark? : Double,
  backlog? : Double,
  exclusive? : Bool,
  host? : String,
  ipv6_only? : Bool,
  reuse_port? : Bool,
  path? : String,
  port? : Double,
  readable_all? : Bool,
  writable_all? : Bool,
) -> BunSocketServerOptions {
  ffi_make_bun_socket_server_options(
    match allow_half_open {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match pause_on_connect {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match no_delay {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match keep_alive {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match keep_alive_initial_delay {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match high_water_mark {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match backlog {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match exclusive {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match host {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match ipv6_only {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match reuse_port {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match path {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match port {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match readable_all {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match writable_all {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `BunSocketServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn BunSocketServerOptions::from_json(json : Json) -> BunSocketServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunStreamOptionsHandle

///|
/// Combined services provided by `@effect/platform-bun/BunWorker`.
///
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type BunWorker

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Duplex

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type FlattenedPipeline

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type LazyArg

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Part

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Persisted

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type PlatformBunConfig

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type PlatformBunEffect

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Readable

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type RedisClient

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Request

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type ServerOptions

///|
/// Construct a `ServerOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ServerOptions`.
pub fn ServerOptions::make(
  host? : String,
  port? : Double,
  backlog? : Double,
  path? : String,
  no_server? : Bool,
  allow_synchronous_events? : Bool,
  auto_pong? : Bool,
  client_tracking? : Bool,
  max_payload? : Double,
  max_buffered_chunks? : Double,
  max_fragments? : Double,
  skip_utf8_validation? : Bool,
) -> ServerOptions {
  ffi_make_server_options(
    match host {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match port {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match backlog {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match path {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match no_server {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match allow_synchronous_events {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match auto_pong {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match client_tracking {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_payload {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_buffered_chunks {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_fragments {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match skip_utf8_validation {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `ServerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ServerOptions::from_json(json : Json) -> ServerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type UserInput

///|
/// - **Extension**: Generated opaque handle for `PlatformBun`.
#external
pub type Worker
