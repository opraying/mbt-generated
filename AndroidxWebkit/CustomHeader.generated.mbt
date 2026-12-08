///|
/// An HTTP header name-value pair that will be sent on requests to origins that match the given origin rules.
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader>
/// java: androidx.webkit.CustomHeader
pub struct CustomHeader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomHeader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomHeader with fn from_jobject(obj) {
  CustomHeader(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomHeader with fn static_class_name() {
  Some(b"androidx/webkit/CustomHeader")
}

///|
pub impl Eq for CustomHeader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomHeader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomHeader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomHeader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomHeader with Eq::{equal, not_equal}

///|
pub extend CustomHeader with Hash::{hash_combine, hash}

///|
pub extend CustomHeader with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomHeader with fn to_repr(self) {
  @debug.Repr::opaque_("CustomHeader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CustomHeader with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomHeader {
  fn as_custom_header(Self) -> CustomHeader
}

///|
pub impl IsCustomHeader for CustomHeader with fn as_custom_header(self) {
  self
}

///|
pub extend CustomHeader with IsCustomHeader::{as_custom_header}

///|
pub impl @JavaLang.IsObject for CustomHeader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomHeader with @JavaLang.IsObject::{as_object}

///|
let m_custom_header__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Two instances of `CustomHeader` are equal if the header name and value, and rule set are equal.
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CustomHeader::equals(
  self : CustomHeader,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_custom_header__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_custom_header__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"hashCode", b"()I", false,
)

///|
/// HashCode for `CustomHeader` is derived from the individual fields.-
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#hashCode()>
pub fn CustomHeader::hash_code(self : CustomHeader) -> Int32 {
  let value = m_custom_header__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_custom_header__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// HTTP Header name
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#getName()>
pub fn CustomHeader::name(self : CustomHeader) -> String {
  let value = m_custom_header__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_custom_header__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V",
  false,
)

///|
/// Create a new custom header for the given name and value, to be added to requests that match the given origin originRules
/// signature: (Ljava/lang/String;Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#CustomHeader(java.lang.String,%20java.lang.String,%20java.util.Set)>
pub fn[T : @JavaUtil.IsSet] CustomHeader::new(
  name : String,
  value : String,
  origin_rules : T,
) -> CustomHeader {
  let args = m_custom_header__new.borrow_args(3)
  args.set_string(0, name)
  args.set_string(1, value)
  let held2 = origin_rules.as_set().as_jobject()
  args.set_obj(2, held2)
  let made = m_custom_header__new.invoke_new(args)
  args.drop_locals()
  m_custom_header__new.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => CustomHeader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomHeader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_custom_header__rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"getRules", b"()Ljava/util/Set;", false,
)

///|
/// Origin patterns where this header is being sent.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#getRules()>
pub fn CustomHeader::rules(
  self : CustomHeader,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_custom_header__rules.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_custom_header__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CustomHeader", b"getValue", b"()Ljava/lang/String;", false,
)

///|
/// HTTP Header value
/// Docs: <https://developer.android.com/reference/androidx/webkit/CustomHeader#getValue()>
pub fn CustomHeader::value(self : CustomHeader) -> String {
  let value = m_custom_header__value.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomHeader::cast(obj : T) -> CustomHeader? {
  @JniRuntime.cast(obj.as_jobject())
}
