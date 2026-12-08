///|
/// Builder for construction of DirectAction.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction.Builder>
/// java: android.app.DirectAction$Builder
pub struct DirectAction_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectAction_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectAction_Builder with fn from_jobject(
  obj,
) {
  DirectAction_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectAction_Builder with fn static_class_name() {
  Some(b"android/app/DirectAction$Builder")
}

///|
pub impl Eq for DirectAction_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectAction_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectAction_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectAction_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectAction_Builder with Eq::{equal, not_equal}

///|
pub extend DirectAction_Builder with Hash::{hash_combine, hash}

///|
pub extend DirectAction_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectAction_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectAction_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectAction_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectAction_Builder {
  fn as_direct_action_builder(Self) -> DirectAction_Builder
}

///|
pub impl IsDirectAction_Builder for DirectAction_Builder with fn as_direct_action_builder(
  self,
) {
  self
}

///|
pub extend DirectAction_Builder with IsDirectAction_Builder::{
  as_direct_action_builder,
}

///|
pub impl @JavaLang.IsObject for DirectAction_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectAction_Builder with @JavaLang.IsObject::{as_object}

///|
let m_direct_action_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction$Builder", b"build", b"()Landroid/app/DirectAction;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction.Builder#build()>
pub fn DirectAction_Builder::build(
  self : DirectAction_Builder,
) -> DirectAction raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_direct_action_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DirectAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DirectAction::from_jobject(obj)
  }
}

///|
pub fn DirectAction_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction$Builder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Creates a new instance.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction.Builder#Builder(java.lang.String)>
pub fn DirectAction_Builder::new(
  id : String,
) -> DirectAction_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_direct_action_builder__new.borrow_args(1)
  args.set_string(0, id)
  let made = m_direct_action_builder__new.invoke_new(args)
  args.drop_locals()
  m_direct_action_builder__new.release_args()
  match made {
    Some(obj) => DirectAction_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DirectAction_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DirectAction_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/app/DirectAction$Builder;",
  false,
)

///|
/// Sets the optional action extras.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DirectAction_Builder::set_extras(
  self : DirectAction_Builder,
  extras : T?,
) -> DirectAction_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_direct_action_builder__set_extras.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DirectAction_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DirectAction_Builder::from_jobject(obj)
  }
}

///|
pub fn DirectAction_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_direct_action_builder__set_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DirectAction$Builder", b"setLocusId", b"(Landroid/content/LocusId;)Landroid/app/DirectAction$Builder;",
  false,
)

///|
/// Sets the optional locus id.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/DirectAction.Builder#setLocusId(android.content.LocusId)>
pub fn[T : @AndroidContent.IsLocusId] DirectAction_Builder::set_locus_id(
  self : DirectAction_Builder,
  locus_id : T?,
) -> DirectAction_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match locus_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locus_id().as_jobject()
  }
  let value = m_direct_action_builder__set_locus_id.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DirectAction_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DirectAction_Builder::from_jobject(obj)
  }
}

///|
pub fn DirectAction_Builder::set_locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] DirectAction_Builder::cast(
  obj : T,
) -> DirectAction_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
