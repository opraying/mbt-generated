///|
/// The plugin state effects how plugins are treated on a page.
/// signature: Ljava/lang/Enum<Landroid/webkit/WebSettings$PluginState;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState>
/// java: android.webkit.WebSettings$PluginState
pub struct WebSettings_PluginState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings_PluginState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_PluginState with fn from_jobject(
  obj,
) {
  WebSettings_PluginState(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings_PluginState with fn static_class_name() {
  Some(b"android/webkit/WebSettings$PluginState")
}

///|
pub impl Eq for WebSettings_PluginState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings_PluginState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings_PluginState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings_PluginState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings_PluginState with Eq::{equal, not_equal}

///|
pub extend WebSettings_PluginState with Hash::{hash_combine, hash}

///|
pub extend WebSettings_PluginState with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings_PluginState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettings_PluginState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettings_PluginState with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings_PluginState {
  fn as_web_settings_plugin_state(Self) -> WebSettings_PluginState
}

///|
pub impl IsWebSettings_PluginState for WebSettings_PluginState with fn as_web_settings_plugin_state(
  self,
) {
  self
}

///|
pub extend WebSettings_PluginState with IsWebSettings_PluginState::{
  as_web_settings_plugin_state,
}

///|
pub impl @JavaIo.IsSerializable for WebSettings_PluginState with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebSettings_PluginState with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WebSettings_PluginState with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WebSettings_PluginState with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WebSettings_PluginState with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WebSettings_PluginState with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WebSettings_PluginState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings_PluginState with @JavaLang.IsObject::{as_object}

///|
let f_web_settings_plugin_state__off : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$PluginState", b"OFF", b"Landroid/webkit/WebSettings$PluginState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState#OFF>
pub fn WebSettings_PluginState::get_off() -> WebSettings_PluginState {
  match f_web_settings_plugin_state__off.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_PluginState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_PluginState::from_jobject(obj)
  }
}

///|
let f_web_settings_plugin_state__on : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$PluginState", b"ON", b"Landroid/webkit/WebSettings$PluginState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState#ON>
pub fn WebSettings_PluginState::get_on() -> WebSettings_PluginState {
  match f_web_settings_plugin_state__on.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_PluginState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_PluginState::from_jobject(obj)
  }
}

///|
let f_web_settings_plugin_state__on_demand : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/webkit/WebSettings$PluginState", b"ON_DEMAND", b"Landroid/webkit/WebSettings$PluginState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState#ON_DEMAND>
pub fn WebSettings_PluginState::get_on_demand() -> WebSettings_PluginState {
  match f_web_settings_plugin_state__on_demand.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WebSettings_PluginState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WebSettings_PluginState::from_jobject(obj)
  }
}

///|
let m_web_settings_plugin_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$PluginState", b"valueOf", b"(Ljava/lang/String;)Landroid/webkit/WebSettings$PluginState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState#valueOf(java.lang.String)>
pub fn WebSettings_PluginState::value_of(
  name : String,
) -> WebSettings_PluginState? {
  let args = m_web_settings_plugin_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_web_settings_plugin_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_web_settings_plugin_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WebSettings_PluginState::from_jobject(obj))
  }
}

///|
let m_web_settings_plugin_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings$PluginState", b"values", b"()[Landroid/webkit/WebSettings$PluginState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings.PluginState#values()>
pub fn WebSettings_PluginState::values() -> @JniRuntime.JObjectArray[
  WebSettings_PluginState,
]? {
  let value = m_web_settings_plugin_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings_PluginState::cast(
  obj : T,
) -> WebSettings_PluginState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WebSettings_PluginState::name(self : WebSettings_PluginState) -> String {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WebSettings_PluginState::ordinal(
  self : WebSettings_PluginState,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WebSettings_PluginState::to_string_(
  self : WebSettings_PluginState,
) -> String {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WebSettings_PluginState::equals(
  self : WebSettings_PluginState,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WebSettings_PluginState::hash_code(
  self : WebSettings_PluginState,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WebSettings_PluginState::clone(
  self : WebSettings_PluginState,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWebSettings_PluginState] WebSettings_PluginState::compare_to(
  self : WebSettings_PluginState,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_web_settings_plugin_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WebSettings_PluginState::declaring_class(
  self : WebSettings_PluginState,
) -> @JavaLang.Class[WebSettings_PluginState] {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WebSettings_PluginState::finalize(
  self : WebSettings_PluginState,
) -> Unit {
  let super_ : @JavaLang.Enum[WebSettings_PluginState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
