///|
/// Docs: <https://developer.android.com/reference/java/net/IDN>
/// java: java.net.IDN
pub struct IDN(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IDN with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IDN with fn from_jobject(obj) {
  IDN(obj)
}

///|
pub impl @JniRuntime.JavaObject for IDN with fn static_class_name() {
  Some(b"java/net/IDN")
}

///|
pub impl Eq for IDN with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IDN with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IDN with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IDN with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IDN with Eq::{equal, not_equal}

///|
pub extend IDN with Hash::{hash_combine, hash}

///|
pub extend IDN with Show::{output, to_string}

///|
pub impl @debug.Debug for IDN with fn to_repr(self) {
  @debug.Repr::opaque_("IDN", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IDN with @debug.Debug::{to_repr}

///|
pub(open) trait IsIDN {
  fn as_idn(Self) -> IDN
}

///|
pub impl IsIDN for IDN with fn as_idn(self) {
  self
}

///|
pub extend IDN with IsIDN::{as_idn}

///|
pub impl @JavaLang.IsObject for IDN with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IDN with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#ALLOW_UNASSIGNED>
pub const IDN_ALLOW_UNASSIGNED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#USE_STD3_ASCII_RULES>
pub const IDN_USE_STD3_ASCII_RULES : Int32 = 2

///|
let m_idn__to_ascii : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/IDN", b"toASCII", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#toASCII(java.lang.String)>
pub fn IDN::to_ascii(input : String) -> String? {
  let args = m_idn__to_ascii.borrow_args(1)
  args.set_string(0, input)
  let value = m_idn__to_ascii.invoke_static_string(args)
  args.drop_locals()
  m_idn__to_ascii.release_args()
  value
}

///|
let m_idn__to_ascii_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/IDN", b"toASCII", b"(Ljava/lang/String;I)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#toASCII(java.lang.String,%20int)>
pub fn IDN::to_ascii_int(input : String, flag : Int32) -> String? {
  let args = m_idn__to_ascii_int.borrow_args(2)
  args.set_string(0, input)
  args.set_i32(1, flag)
  let value = m_idn__to_ascii_int.invoke_static_string(args)
  args.drop_locals()
  m_idn__to_ascii_int.release_args()
  value
}

///|
let m_idn__to_unicode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/IDN", b"toUnicode", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#toUnicode(java.lang.String)>
pub fn IDN::to_unicode(input : String) -> String? {
  let args = m_idn__to_unicode.borrow_args(1)
  args.set_string(0, input)
  let value = m_idn__to_unicode.invoke_static_string(args)
  args.drop_locals()
  m_idn__to_unicode.release_args()
  value
}

///|
let m_idn__to_unicode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/IDN", b"toUnicode", b"(Ljava/lang/String;I)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/IDN#toUnicode(java.lang.String,%20int)>
pub fn IDN::to_unicode_int(input : String, flag : Int32) -> String? {
  let args = m_idn__to_unicode_int.borrow_args(2)
  args.set_string(0, input)
  args.set_i32(1, flag)
  let value = m_idn__to_unicode_int.invoke_static_string(args)
  args.drop_locals()
  m_idn__to_unicode_int.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IDN::cast(obj : T) -> IDN? {
  @JniRuntime.cast(obj.as_jobject())
}
