///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams.Builder>
/// java: android.content.pm.CapabilityParams$Builder
pub struct CapabilityParams_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CapabilityParams_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CapabilityParams_Builder with fn from_jobject(
  obj,
) {
  CapabilityParams_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CapabilityParams_Builder with fn static_class_name() {
  Some(b"android/content/pm/CapabilityParams$Builder")
}

///|
pub impl Eq for CapabilityParams_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CapabilityParams_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CapabilityParams_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CapabilityParams_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CapabilityParams_Builder with Eq::{equal, not_equal}

///|
pub extend CapabilityParams_Builder with Hash::{hash_combine, hash}

///|
pub extend CapabilityParams_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CapabilityParams_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CapabilityParams_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CapabilityParams_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCapabilityParams_Builder {
  fn as_capability_params_builder(Self) -> CapabilityParams_Builder
}

///|
pub impl IsCapabilityParams_Builder for CapabilityParams_Builder with fn as_capability_params_builder(
  self,
) {
  self
}

///|
pub extend CapabilityParams_Builder with IsCapabilityParams_Builder::{
  as_capability_params_builder,
}

///|
pub impl @JavaLang.IsObject for CapabilityParams_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CapabilityParams_Builder with @JavaLang.IsObject::{as_object}

///|
let m_capability_params_builder__add_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams$Builder", b"addAlias", b"(Ljava/lang/String;)Landroid/content/pm/CapabilityParams$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams.Builder#addAlias(java.lang.String)>
pub fn CapabilityParams_Builder::add_alias(
  self : CapabilityParams_Builder,
  alias_ : String,
) -> CapabilityParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_capability_params_builder__add_alias.borrow_args(1)
  args.set_string(0, alias_)
  let value = m_capability_params_builder__add_alias.invoke_obj(self.0, args)
  args.drop_locals()
  m_capability_params_builder__add_alias.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CapabilityParams_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CapabilityParams_Builder::from_jobject(obj)
  }
}

///|
pub fn CapabilityParams_Builder::add_alias_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams$Builder", b"build", b"()Landroid/content/pm/CapabilityParams;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams.Builder#build()>
pub fn CapabilityParams_Builder::build(
  self : CapabilityParams_Builder,
) -> CapabilityParams raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_params_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CapabilityParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CapabilityParams::from_jobject(obj)
  }
}

///|
pub fn CapabilityParams_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_params_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/CapabilityParams$Builder", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/CapabilityParams.Builder#Builder(java.lang.String,%20java.lang.String)>
pub fn CapabilityParams_Builder::new(
  key : String,
  value : String,
) -> CapabilityParams_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_capability_params_builder__new.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let made = m_capability_params_builder__new.invoke_new(args)
  args.drop_locals()
  m_capability_params_builder__new.release_args()
  match made {
    Some(obj) => CapabilityParams_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CapabilityParams_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CapabilityParams_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CapabilityParams_Builder::cast(
  obj : T,
) -> CapabilityParams_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
