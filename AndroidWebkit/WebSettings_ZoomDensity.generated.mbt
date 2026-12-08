///|
/// Enum for specifying the WebView's desired density.
/// signature: Ljava/lang/Enum<Landroid/webkit/WebSettings$ZoomDensity;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity>
/// java: android.webkit.WebSettings$ZoomDensity
pub struct WebSettings_ZoomDensity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings_ZoomDensity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_ZoomDensity with fn from_jobject(
  obj,
) {
  WebSettings_ZoomDensity(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_ZoomDensity with fn static_class_name() {
  Some(b"android/webkit/WebSettings$ZoomDensity")
}

///|
pub impl Eq for WebSettings_ZoomDensity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings_ZoomDensity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings_ZoomDensity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings_ZoomDensity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings_ZoomDensity with Eq::{equal, not_equal}

///|
pub extend WebSettings_ZoomDensity with Hash::{hash_combine, hash}

///|
pub extend WebSettings_ZoomDensity with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings_ZoomDensity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettings_ZoomDensity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettings_ZoomDensity with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings_ZoomDensity {
  fn as_web_settings_zoom_density(Self) -> WebSettings_ZoomDensity
}

///|
pub impl IsWebSettings_ZoomDensity for WebSettings_ZoomDensity with fn as_web_settings_zoom_density(
  self,
) {
  self
}

///|
pub extend WebSettings_ZoomDensity with IsWebSettings_ZoomDensity::{
  as_web_settings_zoom_density,
}

///|
pub impl @JavaIo.IsSerializable for WebSettings_ZoomDensity with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebSettings_ZoomDensity with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WebSettings_ZoomDensity with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WebSettings_ZoomDensity with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WebSettings_ZoomDensity with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WebSettings_ZoomDensity with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WebSettings_ZoomDensity with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings_ZoomDensity with @JavaLang.IsObject::{as_object}

///|
let f_web_settings_zoom_density__close : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$ZoomDensity", b"CLOSE", b"Landroid/webkit/WebSettings$ZoomDensity;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity#CLOSE>
pub fn WebSettings_ZoomDensity::get_close() -> WebSettings_ZoomDensity {
  match f_web_settings_zoom_density__close.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_ZoomDensity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_ZoomDensity::from_jobject(obj)
  }
}

///|
let f_web_settings_zoom_density__far : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$ZoomDensity", b"FAR", b"Landroid/webkit/WebSettings$ZoomDensity;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity#FAR>
pub fn WebSettings_ZoomDensity::get_far() -> WebSettings_ZoomDensity {
  match f_web_settings_zoom_density__far.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_ZoomDensity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_ZoomDensity::from_jobject(obj)
  }
}

///|
let f_web_settings_zoom_density__medium : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$ZoomDensity", b"MEDIUM", b"Landroid/webkit/WebSettings$ZoomDensity;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity#MEDIUM>
pub fn WebSettings_ZoomDensity::get_medium() -> WebSettings_ZoomDensity {
  match f_web_settings_zoom_density__medium.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_ZoomDensity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_ZoomDensity::from_jobject(obj)
  }
}

///|
let m_web_settings_zoom_density__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$ZoomDensity", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/WebSettings$ZoomDensity;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity#valueOf(java.lang.String)>
pub fn WebSettings_ZoomDensity::value_of(
  name : String,
) -> WebSettings_ZoomDensity? {
  let args = m_web_settings_zoom_density__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_web_settings_zoom_density__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_web_settings_zoom_density__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WebSettings_ZoomDensity::from_jobject(obj))
  }
}

///|
let m_web_settings_zoom_density__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$ZoomDensity", b"values", b"()[Landroid/webkit/WebSettings$ZoomDensity;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.ZoomDensity#values()>
pub fn WebSettings_ZoomDensity::values() -> @JniRuntime.JObjectArray[
  WebSettings_ZoomDensity,
]? {
  let value = m_web_settings_zoom_density__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings_ZoomDensity::cast(
  obj : T,
) -> WebSettings_ZoomDensity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WebSettings_ZoomDensity::name(self : WebSettings_ZoomDensity) -> String {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WebSettings_ZoomDensity::ordinal(
  self : WebSettings_ZoomDensity,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WebSettings_ZoomDensity::to_string_(
  self : WebSettings_ZoomDensity,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebSettings_ZoomDensity::equals(
  self : WebSettings_ZoomDensity,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WebSettings_ZoomDensity::hash_code(
  self : WebSettings_ZoomDensity,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WebSettings_ZoomDensity::clone(
  self : WebSettings_ZoomDensity,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWebSettings_ZoomDensity] WebSettings_ZoomDensity::compare_to(
  self : WebSettings_ZoomDensity,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_web_settings_zoom_density())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WebSettings_ZoomDensity::declaring_class(
  self : WebSettings_ZoomDensity,
) -> @JavaLang.Class[WebSettings_ZoomDensity] {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WebSettings_ZoomDensity::finalize(
  self : WebSettings_ZoomDensity,
) -> Unit {
  let super_ : @JavaLang.Enum[WebSettings_ZoomDensity] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
