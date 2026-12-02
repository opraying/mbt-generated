// Generated FFI declarations by scripts/gen-effect.mjs for PlatformBun. Do not edit.

///|
extern "js" fn ffi_address_resolver_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunAddressResolver").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunChildProcessSpawner")
extern "js" fn ffi_child_process_spawner_flatten_command(
  command : @ffi.Js,
) -> FlattenedPipeline = "flattenCommand"

///|
extern "js" fn ffi_child_process_spawner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunChildProcessSpawner").then((m) => m.layer)

///|
extern "js" fn ffi_cluster_http_layer_http_server() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterHttp").then((m) => m.layerHttpServer)

///|
extern "js" fn ffi_opts_bun_cluster_http_options(
  transport : @ffi.Js,
  serialization : @ffi.Js,
  runner_health : @ffi.Js,
  runner_health_k8s : @ffi.Js,
  sharding_config : @ffi.Js,
) -> @ffi.Js =
  #| (transport, serialization, runnerHealth, runnerHealthK8s, shardingConfig) => {
  #|   const _o = {};
  #|   if (transport !== undefined) _o["transport"] = transport;
  #|   if (serialization !== undefined) _o["serialization"] = serialization;
  #|   if (runnerHealth !== undefined) _o["runnerHealth"] = runnerHealth;
  #|   if (runnerHealthK8s !== undefined) _o["runnerHealthK8s"] = runnerHealthK8s;
  #|   if (shardingConfig !== undefined) _o["shardingConfig"] = shardingConfig;
  #|   return _o;
  #| }

///|
#module("@effect/platform-bun/BunClusterHttp")
extern "js" fn ffi_cluster_http_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_26e8bd39(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_cluster_http_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterHttp").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_opts_bun_cluster_socket_options(
  serialization : @ffi.Js,
  runner_health : @ffi.Js,
  runner_health_k8s : @ffi.Js,
  sharding_config : @ffi.Js,
) -> @ffi.Js =
  #| (serialization, runnerHealth, runnerHealthK8s, shardingConfig) => {
  #|   const _o = {};
  #|   if (serialization !== undefined) _o["serialization"] = serialization;
  #|   if (runnerHealth !== undefined) _o["runnerHealth"] = runnerHealth;
  #|   if (runnerHealthK8s !== undefined) _o["runnerHealthK8s"] = runnerHealthK8s;
  #|   if (shardingConfig !== undefined) _o["shardingConfig"] = shardingConfig;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunClusterSocket")
extern "js" fn ffi_cluster_socket_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_3083725f(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    "SocketServerError" => {
      let _e : Error = @Socket.SocketServerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_cluster_socket_layer_k8s_http_client() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerK8sHttpClient)

///|
extern "js" fn ffi_cluster_socket_layer_client_protocol() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerClientProtocol)

///|
extern "js" fn ffi_cluster_socket_layer_socket_server() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunClusterSocket").then((m) => m.layerSocketServer)

///|
extern "js" fn ffi_crypto_layer_secure_random() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerSecureRandom)

///|
extern "js" fn ffi_crypto_layer_digest() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerDigest)

///|
extern "js" fn ffi_crypto_layer_mac() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerMac)

///|
extern "js" fn ffi_crypto_layer_kdf() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKdf)

///|
extern "js" fn ffi_crypto_layer_aead() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerAead)

///|
extern "js" fn ffi_crypto_layer_cipher() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerCipher)

///|
extern "js" fn ffi_crypto_layer_signature() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerSignature)

///|
extern "js" fn ffi_crypto_layer_key_agreement() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKeyAgreement)

///|
extern "js" fn ffi_crypto_layer_key_wrap() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layerKeyWrap)

///|
extern "js" fn ffi_crypto_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunCrypto").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunDatagramSocket")
extern "js" fn ffi_datagram_socket_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_bun_datagram_socket_options(
  receive_buffer : @ffi.Js,
  on_error : @ffi.Js,
) -> @ffi.Js =
  #| (receiveBuffer, onError) => {
  #|   const _o = {};
  #|   if (receiveBuffer !== undefined) _o["receiveBuffer"] = receiveBuffer;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunDatagramSocket")
extern "js" fn ffi_datagram_socket_from_udp_socket(
  acquire : PlatformBunEffect,
  options : @ffi.Js,
) -> @ffi.Js = "fromUdpSocket"

///|
#module("@effect/platform-bun/BunDatagramSocket")
extern "js" fn ffi_datagram_socket_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_bun_dns_options(
  name_servers : @ffi.Js,
  timeout : @ffi.Js,
  tries : @ffi.Js,
) -> @ffi.Js =
  #| (nameServers, timeout, tries) => {
  #|   const _o = {};
  #|   if (nameServers !== undefined) _o["nameServers"] = nameServers;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (tries !== undefined) _o["tries"] = tries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunDns")
extern "js" fn ffi_dns_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_dns_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunDns").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunDns")
extern "js" fn ffi_dns_layer_config(options : BunDnsOptionsHandle) -> @ffi.Js = "layerConfig"

///|
fn _gen_try_decode_union_6809d717(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ConfigError" => {
      let _e : Error = @Config.ConfigError::from_raw(_raw)
      Some(_e)
    }
    "NetAddressError" => {
      let _e : Error = @Net.NetAddressError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_file_system_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunFileSystem").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunHttpClient")
extern "js" fn ffi_http_client_layer_options(
  options : BunHttpClientOptionsHandle,
) -> @ffi.Js = "layerOptions"

///|
extern "js" fn ffi_http_client_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpClient").then((m) => m.layer)

///|
extern "js" fn ffi_http_platform_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpPlatform").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunHttpServer")
extern "js" fn ffi_http_server_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/platform-bun/BunHttpServer")
extern "js" fn ffi_http_server_layer_server(options : @ffi.Js) -> @ffi.Js = "layerServer"

///|
extern "js" fn ffi_http_server_layer_http_services() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerHttpServices)

///|
#module("@effect/platform-bun/BunHttpServer")
extern "js" fn ffi_http_server_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_http_server_layer_test() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunHttpServer").then((m) => m.layerTest)

///|
#module("@effect/platform-bun/BunHttpServer")
extern "js" fn ffi_http_server_layer_config(
  options : PlatformBunConfig,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/platform-bun/BunHttpServerRequest")
extern "js" fn ffi_http_server_request_to_bun_server_request(
  self_ : @ffi.Js,
) -> BunRequest = "toBunServerRequest"

///|
#module("@effect/platform-bun/BunMultipart")
extern "js" fn ffi_multipart_stream(source : Request) -> @ffi.Js = "stream"

///|
fn _gen_decode_upstream_err(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.upstream_error_from_js(e))
  }
}

///|
#module("@effect/platform-bun/BunMultipart")
extern "js" fn ffi_multipart_persisted(source : Request) -> @ffi.Js = "persisted"

///|
extern "js" fn ffi_path_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layer)

///|
extern "js" fn ffi_path_layer_posix() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layerPosix)

///|
extern "js" fn ffi_path_layer_win32() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunPath").then((m) => m.layerWin32)

///|
extern "js" fn ffi_svc_bun_redis_use_(
  self_ : BunRedis,
  f : BunRedisF,
) -> @ffi.Js =
  #| (self_, f) => self_.use(f)

///|
#module("@effect/platform-bun/BunRedis")
extern "js" fn ffi_redis_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/platform-bun/BunRedis")
extern "js" fn ffi_redis_layer_config(options : PlatformBunConfig) -> @ffi.Js = "layerConfig"

///|
extern "js" fn ffi_opts_bun_runtime_options(
  disable_error_reporting : @ffi.Js,
) -> @ffi.Js =
  #| (disableErrorReporting) => {
  #|   const _o = {};
  #|   if (disableErrorReporting !== undefined) _o["disableErrorReporting"] = disableErrorReporting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunRuntime")
extern "js" fn ffi_runtime_run_main(
  effect : @ffi.Js,
  options : @ffi.Js,
) -> Unit = "runMain"

///|
extern "js" fn ffi_services_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunServices").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunSink")
extern "js" fn ffi_sink_from_writable(
  options : BunSinkOptionsHandle,
) -> @ffi.Js = "fromWritable"

///|
#module("@effect/platform-bun/BunSink")
extern "js" fn ffi_sink_from_writable_channel(
  options : BunSinkOptionsHandle,
) -> @ffi.Js = "fromWritableChannel"

///|
extern "js" fn ffi_socket_layer_web_socket_constructor() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunSocket").then((m) => m.layerWebSocketConstructor)

///|
extern "js" fn ffi_opts_bun_socket_options(
  open_timeout : @ffi.Js,
  protocols : @ffi.Js,
  headers : @ffi.Js,
  high_water_mark : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, protocols, headers, highWaterMark) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (protocols !== undefined) _o["protocols"] = protocols;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_layer_web_socket(
  url : String,
  options : @ffi.Js,
) -> @ffi.Js = "layerWebSocket"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_make_net(options : BunSocketOptions) -> @ffi.Js = "makeNet"

///|
extern "js" fn ffi_opts_bun_socket_options_2(
  open_timeout : @ffi.Js,
  chunk_size : @ffi.Js,
  tls_server : @ffi.Js,
  disable_reconnects : @ffi.Js,
) -> @ffi.Js =
  #| (openTimeout, chunkSize, tlsServer, disableReconnects) => {
  #|   const _o = {};
  #|   if (openTimeout !== undefined) _o["openTimeout"] = openTimeout;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (tlsServer !== undefined) _o["tlsServer"] = tlsServer;
  #|   if (disableReconnects !== undefined) _o["disableReconnects"] = disableReconnects;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_from_duplex(
  open_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromDuplex"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_make_net_channel(
  options : BunSocketOptions,
) -> @ffi.Js = "makeNetChannel"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_layer_net(options : BunSocketOptions) -> @ffi.Js = "layerNet"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_make_tls(options : BunSocketOptions) -> @ffi.Js = "makeTls"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_make_tls_channel(
  options : BunSocketOptions,
) -> @ffi.Js = "makeTlsChannel"

///|
#module("@effect/platform-bun/BunSocket")
extern "js" fn ffi_socket_layer_tls(options : BunSocketOptions) -> @ffi.Js = "layerTls"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_make(
  options : BunSocketServerOptions,
) -> @ffi.Js = "make"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_layer(
  options : BunSocketServerOptions,
) -> @ffi.Js = "layer"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_make_tls(
  options : BunSocketServerOptions,
) -> @ffi.Js = "makeTls"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_layer_tls(
  options : BunSocketServerOptions,
) -> @ffi.Js = "layerTls"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_make_web_socket(
  options : ServerOptions,
) -> @ffi.Js = "makeWebSocket"

///|
#module("@effect/platform-bun/BunSocketServer")
extern "js" fn ffi_socket_server_layer_web_socket(
  options : ServerOptions,
) -> @ffi.Js = "layerWebSocket"

///|
extern "js" fn ffi_stdio_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunStdio").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_from_readable_stream(
  options : BunStreamOptionsHandle,
) -> @ffi.Js = "fromReadableStream"

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_from_readable(
  options : BunStreamOptionsHandle,
) -> @ffi.Js = "fromReadable"

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_from_readable_channel(
  options : BunStreamOptionsHandle,
) -> @ffi.Js = "fromReadableChannel"

///|
extern "js" fn ffi_opts_bun_stream_options(
  evaluate : () -> @ffi.Js,
  on_error : @ffi.Js,
  chunk_size : @ffi.Js,
  read_size : @ffi.Js,
  end_on_done : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, onError, chunkSize, readSize, endOnDone, encoding) => {
  #|   const _o = {};
  #|   if (evaluate !== undefined) _o["evaluate"] = evaluate;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   if (chunkSize !== undefined) _o["chunkSize"] = chunkSize;
  #|   if (readSize !== undefined) _o["readSize"] = readSize;
  #|   if (endOnDone !== undefined) _o["endOnDone"] = endOnDone;
  #|   if (encoding !== undefined) _o["encoding"] = encoding;
  #|   return _o;
  #| }

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_from_duplex(options : @ffi.Js) -> @ffi.Js = "fromDuplex"

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_pipe_through_duplex(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "pipeThroughDuplex"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
fn _gen_try_decode_union_none_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_none))
  }
}

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_pipe_through_simple(
  self_ : @ffi.Js,
  duplex : () -> @ffi.Js,
) -> @ffi.Js = "pipeThroughSimple"

///|
fn _gen_try_decode_union_3d369dae(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "UnknownError" => {
      let _e : Error = @Effect.UnknownError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
fn _gen_try_decode_union_3d369dae_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_3d369dae),
    )
  }
}

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_to_readable(stream : @ffi.Js) -> @ffi.Js = "toReadable"

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_to_readable_never(stream : @ffi.Js) -> Readable = "toReadableNever"

///|
extern "js" fn ffi_opts_bun_stream_options_2(
  encoding : @ffi.Js,
  max_bytes : @ffi.Js,
  destroy_on_overflow : @ffi.Js,
) -> @ffi.Js =
  #| (encoding, maxBytes, destroyOnOverflow) => {
  #|   const _o = {};
  #|   if (encoding !== undefined) _o["encoding"] = encoding;
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   if (destroyOnOverflow !== undefined) _o["destroyOnOverflow"] = destroyOnOverflow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_to_string(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toString"

///|
extern "js" fn ffi_opts_bun_stream_options_3(
  max_bytes : @ffi.Js,
  destroy_on_overflow : @ffi.Js,
) -> @ffi.Js =
  #| (maxBytes, destroyOnOverflow) => {
  #|   const _o = {};
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   if (destroyOnOverflow !== undefined) _o["destroyOnOverflow"] = destroyOnOverflow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_to_array_buffer(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toArrayBuffer"

///|
#module("@effect/platform-bun/BunStream")
extern "js" fn ffi_stream_to_uint8_array(
  readable : LazyArg,
  options : @ffi.Js,
) -> @ffi.Js = "toUint8Array"

///|
#module("@effect/platform-bun/BunTerminal")
extern "js" fn ffi_terminal_make(should_quit : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_terminal_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunTerminal").then((m) => m.layer)

///|
#module("@effect/platform-bun/BunWorker")
extern "js" fn ffi_worker_layer(spawn : (@ffi.Js) -> @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_worker_layer_platform() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunWorker").then((m) => m.layerPlatform)

///|
extern "js" fn ffi_worker_runner_layer() -> @ffi.Js =
  #| () => import("@effect/platform-bun/BunWorkerRunner").then((m) => m.layer)

///|
extern "js" fn ffi_make_bun_sink_options_handle(
  evaluate : () -> @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
  end_on_done : @ffi.Js,
  encoding : @ffi.Js,
) -> @ffi.Js =
  #| (evaluate, onError, endOnDone, encoding) => {
  #|   const _o = {};
  #|   if (evaluate !== undefined) _o["evaluate"] = evaluate;
  #|   if (onError !== undefined) _o["onError"] = onError;
  #|   if (endOnDone !== undefined) _o["endOnDone"] = endOnDone;
  #|   if (encoding !== undefined) _o["encoding"] = encoding;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_bun_socket_server_options(
  allow_half_open : @ffi.Js,
  pause_on_connect : @ffi.Js,
  no_delay : @ffi.Js,
  keep_alive : @ffi.Js,
  keep_alive_initial_delay : @ffi.Js,
  high_water_mark : @ffi.Js,
  backlog : @ffi.Js,
  exclusive : @ffi.Js,
  host : @ffi.Js,
  ipv6_only : @ffi.Js,
  reuse_port : @ffi.Js,
  path : @ffi.Js,
  port : @ffi.Js,
  readable_all : @ffi.Js,
  writable_all : @ffi.Js,
) -> @ffi.Js =
  #| (allowHalfOpen, pauseOnConnect, noDelay, keepAlive, keepAliveInitialDelay, highWaterMark, backlog, exclusive, host, ipv6Only, reusePort, path, port, readableAll, writableAll) => {
  #|   const _o = {};
  #|   if (allowHalfOpen !== undefined) _o["allowHalfOpen"] = allowHalfOpen;
  #|   if (pauseOnConnect !== undefined) _o["pauseOnConnect"] = pauseOnConnect;
  #|   if (noDelay !== undefined) _o["noDelay"] = noDelay;
  #|   if (keepAlive !== undefined) _o["keepAlive"] = keepAlive;
  #|   if (keepAliveInitialDelay !== undefined) _o["keepAliveInitialDelay"] = keepAliveInitialDelay;
  #|   if (highWaterMark !== undefined) _o["highWaterMark"] = highWaterMark;
  #|   if (backlog !== undefined) _o["backlog"] = backlog;
  #|   if (exclusive !== undefined) _o["exclusive"] = exclusive;
  #|   if (host !== undefined) _o["host"] = host;
  #|   if (ipv6Only !== undefined) _o["ipv6Only"] = ipv6Only;
  #|   if (reusePort !== undefined) _o["reusePort"] = reusePort;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (readableAll !== undefined) _o["readableAll"] = readableAll;
  #|   if (writableAll !== undefined) _o["writableAll"] = writableAll;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_server_options(
  host : @ffi.Js,
  port : @ffi.Js,
  backlog : @ffi.Js,
  path : @ffi.Js,
  no_server : @ffi.Js,
  allow_synchronous_events : @ffi.Js,
  auto_pong : @ffi.Js,
  client_tracking : @ffi.Js,
  max_payload : @ffi.Js,
  max_buffered_chunks : @ffi.Js,
  max_fragments : @ffi.Js,
  skip_utf8_validation : @ffi.Js,
) -> @ffi.Js =
  #| (host, port, backlog, path, noServer, allowSynchronousEvents, autoPong, clientTracking, maxPayload, maxBufferedChunks, maxFragments, skipUTF8Validation) => {
  #|   const _o = {};
  #|   if (host !== undefined) _o["host"] = host;
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (backlog !== undefined) _o["backlog"] = backlog;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (noServer !== undefined) _o["noServer"] = noServer;
  #|   if (allowSynchronousEvents !== undefined) _o["allowSynchronousEvents"] = allowSynchronousEvents;
  #|   if (autoPong !== undefined) _o["autoPong"] = autoPong;
  #|   if (clientTracking !== undefined) _o["clientTracking"] = clientTracking;
  #|   if (maxPayload !== undefined) _o["maxPayload"] = maxPayload;
  #|   if (maxBufferedChunks !== undefined) _o["maxBufferedChunks"] = maxBufferedChunks;
  #|   if (maxFragments !== undefined) _o["maxFragments"] = maxFragments;
  #|   if (skipUTF8Validation !== undefined) _o["skipUTF8Validation"] = skipUTF8Validation;
  #|   return _o;
  #| }
