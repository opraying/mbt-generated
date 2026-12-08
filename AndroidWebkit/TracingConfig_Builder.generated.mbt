///|
/// Builder used to create `TracingConfig` objects.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder>
/// java: android.webkit.TracingConfig$Builder
pub struct TracingConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracingConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_Builder with fn from_jobject(
  obj,
) {
  TracingConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig_Builder with fn static_class_name() {
  Some(b"android/webkit/TracingConfig$Builder")
}

///|
pub impl Eq for TracingConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracingConfig_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracingConfig_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracingConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracingConfig_Builder with Eq::{equal, not_equal}

///|
pub extend TracingConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend TracingConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TracingConfig_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TracingConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TracingConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracingConfig_Builder {
  fn as_tracing_config_builder(Self) -> TracingConfig_Builder
}

///|
pub impl IsTracingConfig_Builder for TracingConfig_Builder with fn as_tracing_config_builder(
  self,
) {
  self
}

///|
pub extend TracingConfig_Builder with IsTracingConfig_Builder::{
  as_tracing_config_builder,
}

///|
pub impl @JavaLang.IsObject for TracingConfig_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracingConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_tracing_config_builder__add_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"addCategories", b"(Ljava/util/Collection;)Landroid/webkit/TracingConfig$Builder;",
  false,
)

///|
/// Adds custom categories to be included in trace output.
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)Landroid/webkit/TracingConfig$Builder;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#addCategories(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] TracingConfig_Builder::add_categories(
  self : TracingConfig_Builder,
  categories : T,
) -> TracingConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config_builder__add_categories.invoke_obj_obj(
    self.0,
    categories.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TracingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TracingConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn TracingConfig_Builder::add_categories_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config_builder__add_categories_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"addCategories", b"([I)Landroid/webkit/TracingConfig$Builder;",
  false,
)

///|
/// Adds predefined sets of categories to be included in the trace output.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#addCategories(int[])>
pub fn TracingConfig_Builder::add_categories_array_int(
  self : TracingConfig_Builder,
  predefined_categories : @JniRuntime.JIntArray,
) -> TracingConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config_builder__add_categories_array_int.invoke_obj_obj(
    self.0,
    predefined_categories.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TracingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TracingConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn TracingConfig_Builder::add_categories_array_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config_builder__add_categories_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"addCategories", b"([Ljava/lang/String;)Landroid/webkit/TracingConfig$Builder;",
  false,
)

///|
/// Adds custom categories to be included in trace output.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#addCategories(java.lang.String[])>
pub fn TracingConfig_Builder::add_categories_array_string(
  self : TracingConfig_Builder,
  categories : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> TracingConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config_builder__add_categories_array_string.invoke_obj_obj(
    self.0,
    categories.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TracingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TracingConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn TracingConfig_Builder::add_categories_array_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"build", b"()Landroid/webkit/TracingConfig;",
  false,
)

///|
/// Build `TracingConfig` using the current settings.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#build()>
pub fn TracingConfig_Builder::build(
  self : TracingConfig_Builder,
) -> TracingConfig? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TracingConfig::from_jobject(obj))
  }
}

///|
pub fn TracingConfig_Builder::build_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"<init>", b"()V", false,
)

///|
/// Default constructor for Builder.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#Builder()>
pub fn TracingConfig_Builder::new() -> TracingConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_tracing_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => TracingConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TracingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn TracingConfig_Builder::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config_builder__set_tracing_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig$Builder", b"setTracingMode", b"(I)Landroid/webkit/TracingConfig$Builder;",
  false,
)

///|
/// Sets the tracing mode for this configuration.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig.Builder#setTracingMode(int)>
pub fn TracingConfig_Builder::set_tracing_mode(
  self : TracingConfig_Builder,
  tracing_mode : Int32,
) -> TracingConfig_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config_builder__set_tracing_mode.invoke_obj_i32(
    self.0,
    tracing_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TracingConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TracingConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn TracingConfig_Builder::set_tracing_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] TracingConfig_Builder::cast(
  obj : T,
) -> TracingConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
