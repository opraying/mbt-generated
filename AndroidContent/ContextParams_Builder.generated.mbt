///|
/// Builder for creating a `ContextParams`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder>
/// java: android.content.ContextParams$Builder
pub struct ContextParams_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextParams_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextParams_Builder with fn from_jobject(
  obj,
) {
  ContextParams_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextParams_Builder with fn static_class_name() {
  Some(b"android/content/ContextParams$Builder")
}

///|
pub impl Eq for ContextParams_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextParams_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextParams_Builder with Eq::{equal, not_equal}

///|
pub extend ContextParams_Builder with Hash::{hash_combine, hash}

///|
pub extend ContextParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContextParams_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextParams_Builder {
  fn as_context_params_builder(Self) -> ContextParams_Builder
}

///|
pub impl IsContextParams_Builder for ContextParams_Builder with fn as_context_params_builder(
  self,
) {
  self
}

///|
pub extend ContextParams_Builder with IsContextParams_Builder::{
  as_context_params_builder,
}

///|
pub impl @JavaLang.IsObject for ContextParams_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_context_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"build", b"()Landroid/content/ContextParams;",
  false,
)

///|
/// Creates a new instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#build()>
pub fn ContextParams_Builder::build(
  self : ContextParams_Builder,
) -> ContextParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_params_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContextParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContextParams::from_jobject(obj)
  }
}

///|
pub fn ContextParams_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"<init>", b"()V", false,
)

///|
/// Create a new builder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#Builder()>
pub fn ContextParams_Builder::new() -> ContextParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_context_params_builder__new.invoke_new_0()
  match made {
    Some(obj) => ContextParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContextParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContextParams_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params_builder__new_context_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"<init>", b"(Landroid/content/ContextParams;)V",
  false,
)

///|
/// Create a new builder that inherits all sub-parameters by default.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#Builder(android.content.ContextParams)>
pub fn[T : IsContextParams] ContextParams_Builder::new_context_params(
  params : T,
) -> ContextParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_context_params_builder__new_context_params.invoke_new_obj(
    params.as_context_params().as_jobject(),
  )
  match made {
    Some(obj) => ContextParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContextParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContextParams_Builder::new_context_params_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params_builder__set_attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"setAttributionTag", b"(Ljava/lang/String;)Landroid/content/ContextParams$Builder;",
  false,
)

///|
/// Sets an attribution tag against which to track permission accesses.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#setAttributionTag(java.lang.String)>
pub fn ContextParams_Builder::set_attribution_tag(
  self : ContextParams_Builder,
  attribution_tag : String?,
) -> ContextParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context_params_builder__set_attribution_tag.borrow_args(1)
  args.set_string_opt(0, attribution_tag)
  let value = m_context_params_builder__set_attribution_tag.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_params_builder__set_attribution_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContextParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContextParams_Builder::from_jobject(obj)
  }
}

///|
pub fn ContextParams_Builder::set_attribution_tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params_builder__set_next_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"setNextAttributionSource", b"(Landroid/content/AttributionSource;)Landroid/content/ContextParams$Builder;",
  false,
)

///|
/// Sets the attribution source for the app on whose behalf you are doing the work.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#setNextAttributionSource(android.content.AttributionSource)>
pub fn[T : IsAttributionSource] ContextParams_Builder::set_next_attribution_source(
  self : ContextParams_Builder,
  next : T?,
) -> ContextParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match next {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribution_source().as_jobject()
  }
  let value = m_context_params_builder__set_next_attribution_source.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ContextParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContextParams_Builder::from_jobject(obj)
  }
}

///|
pub fn ContextParams_Builder::set_next_attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_params_builder__set_should_register_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextParams$Builder", b"setShouldRegisterAttributionSource",
  b"(Z)Landroid/content/ContextParams$Builder;", false,
)

///|
/// Sets whether the attribution source associated with the context created from these params should be registered.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextParams.Builder#setShouldRegisterAttributionSource(boolean)>
pub fn ContextParams_Builder::set_should_register_attribution_source(
  self : ContextParams_Builder,
  should_register : Bool,
) -> ContextParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_context_params_builder__set_should_register_attribution_source.borrow_args(
    1,
  )
  args.set_bool(0, should_register)
  let value = m_context_params_builder__set_should_register_attribution_source.invoke_obj(
    self.0,
    args,
  )
  m_context_params_builder__set_should_register_attribution_source.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ContextParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContextParams_Builder::from_jobject(obj)
  }
}

///|
pub fn ContextParams_Builder::set_should_register_attribution_source_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextParams_Builder::cast(
  obj : T,
) -> ContextParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
