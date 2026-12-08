///|
/// Enum for specifying the text size.
/// signature: Ljava/lang/Enum<Landroid/webkit/WebSettings$TextSize;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize>
/// java: android.webkit.WebSettings$TextSize
pub struct WebSettings_TextSize(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings_TextSize with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_TextSize with fn from_jobject(
  obj,
) {
  WebSettings_TextSize(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_TextSize with fn static_class_name() {
  Some(b"android/webkit/WebSettings$TextSize")
}

///|
pub impl Eq for WebSettings_TextSize with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings_TextSize with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings_TextSize with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings_TextSize with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings_TextSize with Eq::{equal, not_equal}

///|
pub extend WebSettings_TextSize with Hash::{hash_combine, hash}

///|
pub extend WebSettings_TextSize with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings_TextSize with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettings_TextSize",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettings_TextSize with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings_TextSize {
  fn as_web_settings_text_size(Self) -> WebSettings_TextSize
}

///|
pub impl IsWebSettings_TextSize for WebSettings_TextSize with fn as_web_settings_text_size(
  self,
) {
  self
}

///|
pub extend WebSettings_TextSize with IsWebSettings_TextSize::{
  as_web_settings_text_size,
}

///|
pub impl @JavaIo.IsSerializable for WebSettings_TextSize with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebSettings_TextSize with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for WebSettings_TextSize with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WebSettings_TextSize with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WebSettings_TextSize with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WebSettings_TextSize with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WebSettings_TextSize with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings_TextSize with @JavaLang.IsObject::{as_object}

///|
let f_web_settings_text_size__larger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$TextSize", b"LARGER", b"Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#LARGER>
pub fn WebSettings_TextSize::get_larger() -> WebSettings_TextSize {
  match f_web_settings_text_size__larger.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_TextSize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_TextSize::from_jobject(obj)
  }
}

///|
let f_web_settings_text_size__largest : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$TextSize", b"LARGEST", b"Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#LARGEST>
pub fn WebSettings_TextSize::get_largest() -> WebSettings_TextSize {
  match f_web_settings_text_size__largest.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_TextSize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_TextSize::from_jobject(obj)
  }
}

///|
let f_web_settings_text_size__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$TextSize", b"NORMAL", b"Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#NORMAL>
pub fn WebSettings_TextSize::get_normal() -> WebSettings_TextSize {
  match f_web_settings_text_size__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_TextSize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_TextSize::from_jobject(obj)
  }
}

///|
let f_web_settings_text_size__smaller : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$TextSize", b"SMALLER", b"Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#SMALLER>
pub fn WebSettings_TextSize::get_smaller() -> WebSettings_TextSize {
  match f_web_settings_text_size__smaller.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_TextSize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_TextSize::from_jobject(obj)
  }
}

///|
let f_web_settings_text_size__smallest : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$TextSize", b"SMALLEST", b"Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#SMALLEST>
pub fn WebSettings_TextSize::get_smallest() -> WebSettings_TextSize {
  match f_web_settings_text_size__smallest.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_TextSize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_TextSize::from_jobject(obj)
  }
}

///|
let m_web_settings_text_size__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$TextSize", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#valueOf(java.lang.String)>
pub fn WebSettings_TextSize::value_of(name : String) -> WebSettings_TextSize? {
  let args = m_web_settings_text_size__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_web_settings_text_size__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_web_settings_text_size__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WebSettings_TextSize::from_jobject(obj))
  }
}

///|
let m_web_settings_text_size__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$TextSize", b"values", b"()[Landroid/webkit/WebSettings$TextSize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.TextSize#values()>
pub fn WebSettings_TextSize::values() -> @JniRuntime.JObjectArray[
  WebSettings_TextSize,
]? {
  let value = m_web_settings_text_size__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings_TextSize::cast(
  obj : T,
) -> WebSettings_TextSize? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WebSettings_TextSize::name(self : WebSettings_TextSize) -> String {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WebSettings_TextSize::ordinal(self : WebSettings_TextSize) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WebSettings_TextSize::to_string_(self : WebSettings_TextSize) -> String {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebSettings_TextSize::equals(
  self : WebSettings_TextSize,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WebSettings_TextSize::hash_code(self : WebSettings_TextSize) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WebSettings_TextSize::clone(
  self : WebSettings_TextSize,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWebSettings_TextSize] WebSettings_TextSize::compare_to(
  self : WebSettings_TextSize,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_web_settings_text_size())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WebSettings_TextSize::declaring_class(
  self : WebSettings_TextSize,
) -> @JavaLang.Class[WebSettings_TextSize] {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WebSettings_TextSize::finalize(self : WebSettings_TextSize) -> Unit {
  let super_ : @JavaLang.Enum[WebSettings_TextSize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
