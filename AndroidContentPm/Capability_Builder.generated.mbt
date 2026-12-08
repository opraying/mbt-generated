///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability.Builder>
/// java: android.content.pm.Capability$Builder
pub struct Capability_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Capability_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Capability_Builder with fn from_jobject(obj) {
  Capability_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Capability_Builder with fn static_class_name() {
  Some(b"android/content/pm/Capability$Builder")
}

///|
pub impl Eq for Capability_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Capability_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Capability_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Capability_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Capability_Builder with Eq::{equal, not_equal}

///|
pub extend Capability_Builder with Hash::{hash_combine, hash}

///|
pub extend Capability_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Capability_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Capability_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Capability_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCapability_Builder {
  fn as_capability_builder(Self) -> Capability_Builder
}

///|
pub impl IsCapability_Builder for Capability_Builder with fn as_capability_builder(
  self,
) {
  self
}

///|
pub extend Capability_Builder with IsCapability_Builder::{as_capability_builder}

///|
pub impl @JavaLang.IsObject for Capability_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Capability_Builder with @JavaLang.IsObject::{as_object}

///|
let m_capability_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability$Builder", b"build", b"()Landroid/content/pm/Capability;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability.Builder#build()>
pub fn Capability_Builder::build(
  self : Capability_Builder,
) -> Capability raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_capability_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Capability::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Capability::from_jobject(obj)
  }
}

///|
pub fn Capability_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_capability_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/Capability$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/Capability.Builder#Builder(java.lang.String)>
pub fn Capability_Builder::new(
  name : String,
) -> Capability_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_capability_builder__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_capability_builder__new.invoke_new(args)
  args.drop_locals()
  m_capability_builder__new.release_args()
  match made {
    Some(obj) => Capability_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Capability_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Capability_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Capability_Builder::cast(
  obj : T,
) -> Capability_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
