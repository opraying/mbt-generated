///|
/// The Java representation of the HTML5 PostMessage event.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat>
/// java: androidx.webkit.WebMessageCompat
pub struct WebMessageCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat with fn from_jobject(obj) {
  WebMessageCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessageCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebMessageCompat")
}

///|
pub impl Eq for WebMessageCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessageCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessageCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessageCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessageCompat with Eq::{equal, not_equal}

///|
pub extend WebMessageCompat with Hash::{hash_combine, hash}

///|
pub extend WebMessageCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebMessageCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebMessageCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebMessageCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebMessageCompat {
  fn as_web_message_compat(Self) -> WebMessageCompat
}

///|
pub impl IsWebMessageCompat for WebMessageCompat with fn as_web_message_compat(
  self,
) {
  self
}

///|
pub extend WebMessageCompat with IsWebMessageCompat::{as_web_message_compat}

///|
pub impl @JavaLang.IsObject for WebMessageCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessageCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#TYPE_ARRAY_BUFFER>
pub const WebMessageCompat_TYPE_ARRAY_BUFFER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#TYPE_STRING>
pub const WebMessageCompat_TYPE_STRING : Int32 = 0

///|
let m_web_message_compat__array_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"getArrayBuffer", b"()[B", false,
)

///|
/// Returns the ArrayBuffer data of message.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#getArrayBuffer()>
pub fn WebMessageCompat::array_buffer(
  self : WebMessageCompat,
) -> @JniRuntime.JByteArray {
  let value = m_web_message_compat__array_buffer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_web_message_compat__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"getData", b"()Ljava/lang/String;", false,
)

///|
/// Returns the String data of the message.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#getData()>
pub fn WebMessageCompat::data(self : WebMessageCompat) -> String? {
  let value = m_web_message_compat__data.invoke_string_0(self.0)
  value
}

///|
let m_web_message_compat__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"getType", b"()I", false,
)

///|
/// Returns the payload type of the message.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#getType()>
pub fn WebMessageCompat::get_type(self : WebMessageCompat) -> Int32 {
  let value = m_web_message_compat__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_web_message_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a WebMessage with String payload.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#WebMessageCompat(java.lang.String)>
pub fn WebMessageCompat::new(data : String?) -> WebMessageCompat {
  let args = m_web_message_compat__new.borrow_args(1)
  args.set_string_opt(0, data)
  let made = m_web_message_compat__new.invoke_new(args)
  args.drop_locals()
  m_web_message_compat__new.release_args()
  match made {
    Some(obj) => WebMessageCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessageCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message_compat__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"<init>", b"([B)V", false,
)

///|
/// Creates a WebMessage with JavaScript ArrayBuffer payload.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#WebMessageCompat(byte[])>
pub fn WebMessageCompat::new_array_byte(
  array_buffer : @JniRuntime.JByteArray,
) -> WebMessageCompat {
  let made = m_web_message_compat__new_array_byte.invoke_new_obj(
    array_buffer.as_jobject(),
  )
  match made {
    Some(obj) => WebMessageCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessageCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message_compat__new_array_byte_array_web_message_port_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"<init>", b"([B[Landroidx/webkit/WebMessagePortCompat;)V",
  false,
)

///|
/// Creates a WebMessage with JavaScript ArrayBuffer payload.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#WebMessageCompat(byte[],%20androidx.webkit.WebMessagePortCompat[])>
pub fn WebMessageCompat::new_array_byte_array_web_message_port_compat(
  array_buffer : @JniRuntime.JByteArray,
  ports : @JniRuntime.JObjectArray[WebMessagePortCompat]?,
) -> WebMessageCompat {
  let args = m_web_message_compat__new_array_byte_array_web_message_port_compat.borrow_args(
    2,
  )
  let held0 = array_buffer.as_jobject()
  args.set_obj(0, held0)
  let held1 = match ports {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_web_message_compat__new_array_byte_array_web_message_port_compat.invoke_new(
    args,
  )
  m_web_message_compat__new_array_byte_array_web_message_port_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebMessageCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessageCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message_compat__new_array_web_message_port_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"<init>", b"(Ljava/lang/String;[Landroidx/webkit/WebMessagePortCompat;)V",
  false,
)

///|
/// Creates a WebMessage with String payload.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#WebMessageCompat(java.lang.String,%20androidx.webkit.WebMessagePortCompat[])>
pub fn WebMessageCompat::new_array_web_message_port_compat(
  data : String?,
  ports : @JniRuntime.JObjectArray[WebMessagePortCompat]?,
) -> WebMessageCompat {
  let args = m_web_message_compat__new_array_web_message_port_compat.borrow_args(
    2,
  )
  args.set_string_opt(0, data)
  let held1 = match ports {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_web_message_compat__new_array_web_message_port_compat.invoke_new(
    args,
  )
  args.drop_locals()
  m_web_message_compat__new_array_web_message_port_compat.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WebMessageCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessageCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_message_compat__ports : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessageCompat", b"getPorts", b"()[Landroidx/webkit/WebMessagePortCompat;",
  false,
)

///|
/// Returns the ports that are sent with the message, or `null` if no port is sent.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessageCompat#getPorts()>
pub fn WebMessageCompat::ports(
  self : WebMessageCompat,
) -> @JniRuntime.JObjectArray[WebMessagePortCompat]? {
  let value = m_web_message_compat__ports.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessageCompat::cast(
  obj : T,
) -> WebMessageCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
