///|
/// MailTo URL parser This class parses a mailto scheme URL and then can be queried for the parsed parameters.
/// Docs: <https://developer.android.com/reference/android/net/MailTo>
/// java: android.net.MailTo
pub struct MailTo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MailTo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MailTo with fn from_jobject(obj) {
  MailTo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MailTo with fn static_class_name() {
  Some(b"android/net/MailTo")
}

///|
pub impl Eq for MailTo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MailTo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MailTo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MailTo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MailTo with Eq::{equal, not_equal}

///|
pub extend MailTo with Hash::{hash_combine, hash}

///|
pub extend MailTo with Show::{output, to_string}

///|
pub impl @debug.Debug for MailTo with fn to_repr(self) {
  @debug.Repr::opaque_("MailTo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MailTo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMailTo {
  fn as_mail_to(Self) -> MailTo
}

///|
pub impl IsMailTo for MailTo with fn as_mail_to(self) {
  self
}

///|
pub extend MailTo with IsMailTo::{as_mail_to}

///|
pub impl @JavaLang.IsObject for MailTo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MailTo with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/MailTo#MAILTO_SCHEME>
pub const MailTo_MAILTO_SCHEME : String = "mailto:"

///|
let m_mail_to__body : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"getBody", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the body line from the parsed mailto URL.
/// Docs: <https://developer.android.com/reference/android/net/MailTo#getBody()>
pub fn MailTo::body(self : MailTo) -> String? {
  let value = m_mail_to__body.invoke_string_0(self.0)
  value
}

///|
let m_mail_to__cc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"getCc", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the CC address line from the parsed mailto URL.
/// Docs: <https://developer.android.com/reference/android/net/MailTo#getCc()>
pub fn MailTo::cc(self : MailTo) -> String? {
  let value = m_mail_to__cc.invoke_string_0(self.0)
  value
}

///|
let m_mail_to__headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"getHeaders", b"()Ljava/util/Map;", false,
)

///|
/// Retrieve all the parsed email headers from the mailto URL
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/net/MailTo#getHeaders()>
pub fn MailTo::headers(
  self : MailTo,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_mail_to__headers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_mail_to__is_mail_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"isMailTo", b"(Ljava/lang/String;)Z", true,
)

///|
/// Test to see if the given string is a mailto URL
/// Docs: <https://developer.android.com/reference/android/net/MailTo#isMailTo(java.lang.String)>
pub fn MailTo::is_mail_to(url : String) -> Bool {
  let args = m_mail_to__is_mail_to.borrow_args(1)
  args.set_string(0, url)
  let value = m_mail_to__is_mail_to.invoke_static_bool(args)
  args.drop_locals()
  m_mail_to__is_mail_to.release_args()
  value
}

///|
let m_mail_to__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"parse", b"(Ljava/lang/String;)Landroid/net/MailTo;", true,
)

///|
/// Parse and decode a mailto scheme string.
/// Docs: <https://developer.android.com/reference/android/net/MailTo#parse(java.lang.String)>
pub fn MailTo::parse(url : String) -> MailTo? {
  let args = m_mail_to__parse.borrow_args(1)
  args.set_string(0, url)
  let value = m_mail_to__parse.invoke_static_obj(args)
  args.drop_locals()
  m_mail_to__parse.release_args()
  match value {
    None => None
    Some(obj) => Some(MailTo::from_jobject(obj))
  }
}

///|
let m_mail_to__subject : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"getSubject", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the subject line from the parsed mailto URL.
/// Docs: <https://developer.android.com/reference/android/net/MailTo#getSubject()>
pub fn MailTo::subject(self : MailTo) -> String? {
  let value = m_mail_to__subject.invoke_string_0(self.0)
  value
}

///|
let m_mail_to__to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"getTo", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the To address line from the parsed mailto URL.
/// Docs: <https://developer.android.com/reference/android/net/MailTo#getTo()>
pub fn MailTo::to(self : MailTo) -> String? {
  let value = m_mail_to__to.invoke_string_0(self.0)
  value
}

///|
let m_mail_to__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MailTo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/MailTo#toString()>
pub fn MailTo::to_string_(self : MailTo) -> String? {
  let value = m_mail_to__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MailTo::cast(obj : T) -> MailTo? {
  @JniRuntime.cast(obj.as_jobject())
}
