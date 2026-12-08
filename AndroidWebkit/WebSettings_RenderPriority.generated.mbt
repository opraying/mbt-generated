///|
/// signature: Ljava/lang/Enum<Landroid/webkit/WebSettings$RenderPriority;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority>
/// java: android.webkit.WebSettings$RenderPriority
pub struct WebSettings_RenderPriority(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings_RenderPriority with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_RenderPriority with fn from_jobject(
  obj,
) {
  WebSettings_RenderPriority(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_RenderPriority with fn static_class_name() {
  Some(b"android/webkit/WebSettings$RenderPriority")
}

///|
pub impl Eq for WebSettings_RenderPriority with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings_RenderPriority with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings_RenderPriority with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings_RenderPriority with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings_RenderPriority with Eq::{equal, not_equal}

///|
pub extend WebSettings_RenderPriority with Hash::{hash_combine, hash}

///|
pub extend WebSettings_RenderPriority with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings_RenderPriority with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettings_RenderPriority",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettings_RenderPriority with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings_RenderPriority {
  fn as_web_settings_render_priority(Self) -> WebSettings_RenderPriority
}

///|
pub impl IsWebSettings_RenderPriority for WebSettings_RenderPriority with fn as_web_settings_render_priority(
  self,
) {
  self
}

///|
pub extend WebSettings_RenderPriority with IsWebSettings_RenderPriority::{
  as_web_settings_render_priority,
}

///|
pub impl @JavaIo.IsSerializable for WebSettings_RenderPriority with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebSettings_RenderPriority with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WebSettings_RenderPriority with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WebSettings_RenderPriority with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for WebSettings_RenderPriority with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WebSettings_RenderPriority with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WebSettings_RenderPriority with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings_RenderPriority with @JavaLang.IsObject::{as_object}

///|
let f_web_settings_render_priority__high : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$RenderPriority", b"HIGH", b"Landroid/webkit/WebSettings$RenderPriority;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority#HIGH>
pub fn WebSettings_RenderPriority::get_high() -> WebSettings_RenderPriority {
  match f_web_settings_render_priority__high.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_RenderPriority::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_RenderPriority::from_jobject(obj)
  }
}

///|
let f_web_settings_render_priority__low : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$RenderPriority", b"LOW", b"Landroid/webkit/WebSettings$RenderPriority;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority#LOW>
pub fn WebSettings_RenderPriority::get_low() -> WebSettings_RenderPriority {
  match f_web_settings_render_priority__low.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_RenderPriority::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_RenderPriority::from_jobject(obj)
  }
}

///|
let f_web_settings_render_priority__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$RenderPriority", b"NORMAL", b"Landroid/webkit/WebSettings$RenderPriority;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority#NORMAL>
pub fn WebSettings_RenderPriority::get_normal() -> WebSettings_RenderPriority {
  match f_web_settings_render_priority__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_RenderPriority::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_RenderPriority::from_jobject(obj)
  }
}

///|
let m_web_settings_render_priority__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$RenderPriority", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/WebSettings$RenderPriority;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority#valueOf(java.lang.String)>
pub fn WebSettings_RenderPriority::value_of(
  name : String,
) -> WebSettings_RenderPriority? {
  let args = m_web_settings_render_priority__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_web_settings_render_priority__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_web_settings_render_priority__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WebSettings_RenderPriority::from_jobject(obj))
  }
}

///|
let m_web_settings_render_priority__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$RenderPriority", b"values", b"()[Landroid/webkit/WebSettings$RenderPriority;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.RenderPriority#values()>
pub fn WebSettings_RenderPriority::values() -> @JniRuntime.JObjectArray[
  WebSettings_RenderPriority,
]? {
  let value = m_web_settings_render_priority__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings_RenderPriority::cast(
  obj : T,
) -> WebSettings_RenderPriority? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WebSettings_RenderPriority::name(
  self : WebSettings_RenderPriority,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WebSettings_RenderPriority::ordinal(
  self : WebSettings_RenderPriority,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WebSettings_RenderPriority::to_string_(
  self : WebSettings_RenderPriority,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebSettings_RenderPriority::equals(
  self : WebSettings_RenderPriority,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WebSettings_RenderPriority::hash_code(
  self : WebSettings_RenderPriority,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WebSettings_RenderPriority::clone(
  self : WebSettings_RenderPriority,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWebSettings_RenderPriority] WebSettings_RenderPriority::compare_to(
  self : WebSettings_RenderPriority,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_web_settings_render_priority())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WebSettings_RenderPriority::declaring_class(
  self : WebSettings_RenderPriority,
) -> @JavaLang.Class[WebSettings_RenderPriority] {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WebSettings_RenderPriority::finalize(
  self : WebSettings_RenderPriority,
) -> Unit {
  let super_ : @JavaLang.Enum[WebSettings_RenderPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
