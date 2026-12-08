///|
/// Enum for controlling the layout of html.
/// signature: Ljava/lang/Enum<Landroid/webkit/WebSettings$LayoutAlgorithm;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm>
/// java: android.webkit.WebSettings$LayoutAlgorithm
pub struct WebSettings_LayoutAlgorithm(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings_LayoutAlgorithm with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_LayoutAlgorithm with fn from_jobject(
  obj,
) {
  WebSettings_LayoutAlgorithm(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_LayoutAlgorithm with fn static_class_name() {
  Some(b"android/webkit/WebSettings$LayoutAlgorithm")
}

///|
pub impl Eq for WebSettings_LayoutAlgorithm with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings_LayoutAlgorithm with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings_LayoutAlgorithm with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings_LayoutAlgorithm with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings_LayoutAlgorithm with Eq::{equal, not_equal}

///|
pub extend WebSettings_LayoutAlgorithm with Hash::{hash_combine, hash}

///|
pub extend WebSettings_LayoutAlgorithm with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings_LayoutAlgorithm with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettings_LayoutAlgorithm",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettings_LayoutAlgorithm with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings_LayoutAlgorithm {
  fn as_web_settings_layout_algorithm(Self) -> WebSettings_LayoutAlgorithm
}

///|
pub impl IsWebSettings_LayoutAlgorithm for WebSettings_LayoutAlgorithm with fn as_web_settings_layout_algorithm(
  self,
) {
  self
}

///|
pub extend WebSettings_LayoutAlgorithm with IsWebSettings_LayoutAlgorithm::{
  as_web_settings_layout_algorithm,
}

///|
pub impl @JavaIo.IsSerializable for WebSettings_LayoutAlgorithm with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebSettings_LayoutAlgorithm with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WebSettings_LayoutAlgorithm with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WebSettings_LayoutAlgorithm with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for WebSettings_LayoutAlgorithm with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WebSettings_LayoutAlgorithm with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WebSettings_LayoutAlgorithm with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings_LayoutAlgorithm with @JavaLang.IsObject::{as_object}

///|
let f_web_settings_layout_algorithm__narrow_columns : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"NARROW_COLUMNS", b"Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#NARROW_COLUMNS>
pub fn WebSettings_LayoutAlgorithm::get_narrow_columns() -> WebSettings_LayoutAlgorithm {
  match f_web_settings_layout_algorithm__narrow_columns.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_LayoutAlgorithm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_LayoutAlgorithm::from_jobject(obj)
  }
}

///|
let f_web_settings_layout_algorithm__normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"NORMAL", b"Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#NORMAL>
pub fn WebSettings_LayoutAlgorithm::get_normal() -> WebSettings_LayoutAlgorithm {
  match f_web_settings_layout_algorithm__normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_LayoutAlgorithm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_LayoutAlgorithm::from_jobject(obj)
  }
}

///|
let f_web_settings_layout_algorithm__single_column : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"SINGLE_COLUMN", b"Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#SINGLE_COLUMN>
pub fn WebSettings_LayoutAlgorithm::get_single_column() -> WebSettings_LayoutAlgorithm {
  match f_web_settings_layout_algorithm__single_column.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_LayoutAlgorithm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_LayoutAlgorithm::from_jobject(obj)
  }
}

///|
let f_web_settings_layout_algorithm__text_autosizing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"TEXT_AUTOSIZING", b"Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#TEXT_AUTOSIZING>
pub fn WebSettings_LayoutAlgorithm::get_text_autosizing() -> WebSettings_LayoutAlgorithm {
  match f_web_settings_layout_algorithm__text_autosizing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_LayoutAlgorithm::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_LayoutAlgorithm::from_jobject(obj)
  }
}

///|
let m_web_settings_layout_algorithm__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#valueOf(java.lang.String)>
pub fn WebSettings_LayoutAlgorithm::value_of(
  name : String,
) -> WebSettings_LayoutAlgorithm? {
  let args = m_web_settings_layout_algorithm__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_web_settings_layout_algorithm__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_web_settings_layout_algorithm__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WebSettings_LayoutAlgorithm::from_jobject(obj))
  }
}

///|
let m_web_settings_layout_algorithm__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$LayoutAlgorithm", b"values", b"()[Landroid/webkit/WebSettings$LayoutAlgorithm;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.LayoutAlgorithm#values()>
pub fn WebSettings_LayoutAlgorithm::values() -> @JniRuntime.JObjectArray[
  WebSettings_LayoutAlgorithm,
]? {
  let value = m_web_settings_layout_algorithm__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings_LayoutAlgorithm::cast(
  obj : T,
) -> WebSettings_LayoutAlgorithm? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WebSettings_LayoutAlgorithm::name(
  self : WebSettings_LayoutAlgorithm,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WebSettings_LayoutAlgorithm::ordinal(
  self : WebSettings_LayoutAlgorithm,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WebSettings_LayoutAlgorithm::to_string_(
  self : WebSettings_LayoutAlgorithm,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebSettings_LayoutAlgorithm::equals(
  self : WebSettings_LayoutAlgorithm,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WebSettings_LayoutAlgorithm::hash_code(
  self : WebSettings_LayoutAlgorithm,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WebSettings_LayoutAlgorithm::clone(
  self : WebSettings_LayoutAlgorithm,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWebSettings_LayoutAlgorithm] WebSettings_LayoutAlgorithm::compare_to(
  self : WebSettings_LayoutAlgorithm,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_web_settings_layout_algorithm())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WebSettings_LayoutAlgorithm::declaring_class(
  self : WebSettings_LayoutAlgorithm,
) -> @JavaLang.Class[WebSettings_LayoutAlgorithm] {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WebSettings_LayoutAlgorithm::finalize(
  self : WebSettings_LayoutAlgorithm,
) -> Unit {
  let super_ : @JavaLang.Enum[WebSettings_LayoutAlgorithm] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
