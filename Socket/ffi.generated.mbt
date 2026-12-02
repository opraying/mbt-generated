// Generated FFI declarations by scripts/gen-effect.mjs for Socket. Do not edit.

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make(
  options : DatagramSocketOptionsHandle,
) -> DatagramSocket = "make"

///|
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_is_datagram_socket_error(
  u : @ffi.Js,
) -> Bool = "isDatagramSocketError"

///|
extern "js" fn ffi_opts_datagram_socket_options(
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
#module("effect/socket/DatagramSocket")
extern "js" fn ffi_datagram_socket_make_from_backing_socket(
  open_ : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeFromBackingSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket(u : @ffi.Js) -> Bool = "isSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_reader_bytes(self_ : Socket) -> @ffi.Js = "readerBytes"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_reader_string(
  self_ : Socket,
  encoding : @ffi.Js,
) -> @ffi.Js = "readerString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_is_socket_error(u : @ffi.Js) -> Bool = "isSocketError"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_channel(self_ : Socket) -> Channel = "toChannel"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_socket_to_channel_string(
  self_ : Socket,
  encoding : @ffi.Js,
) -> Channel = "toChannelString"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_to_channel_with() -> SocketToChannelWithOut = "toChannelWith"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_channel() -> Channel = "makeChannel"

///|
extern "js" fn ffi_svc_web_socket_close(
  self_ : WebSocket,
  code : @ffi.Js,
  reason : @ffi.Js,
) -> @ffi.Js =
  #| (self_, code, reason) => self_.close(code, reason)

///|
extern "js" fn ffi_svc_web_socket_send(
  self_ : WebSocket,
  data : String,
) -> @ffi.Js =
  #| (self_, data) => self_.send(data)

///|
extern "js" fn ffi_opts_socket_options(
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
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket(url : String, options : @ffi.Js) -> @ffi.Js = "makeWebSocket"

///|
#module("effect/socket/Socket")
extern "js" fn ffi_make_web_socket_channel(
  url : String,
  options : @ffi.Js,
) -> Channel = "makeWebSocketChannel"

///|
extern "js" fn ffi_svc_socket_server_run(
  self_ : SocketServer,
  handler : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, handler) => self_.run(handler)
