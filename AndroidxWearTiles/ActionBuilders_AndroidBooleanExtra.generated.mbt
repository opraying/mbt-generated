///|
/// A boolean value that can be added to an Android intent's extras.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidBooleanExtra>
/// java: androidx.wear.tiles.ActionBuilders$AndroidBooleanExtra
pub struct ActionBuilders_AndroidBooleanExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidBooleanExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidBooleanExtra with fn static_class_name() {
  Some(b"androidx/wear/tiles/ActionBuilders$AndroidBooleanExtra")
}

///|
pub impl Eq for ActionBuilders_AndroidBooleanExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidBooleanExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidBooleanExtra with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidBooleanExtra with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidBooleanExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidBooleanExtra with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidBooleanExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidBooleanExtra {
  fn as_action_builders_android_boolean_extra(Self) -> ActionBuilders_AndroidBooleanExtra
}

///|
pub impl IsActionBuilders_AndroidBooleanExtra for ActionBuilders_AndroidBooleanExtra with fn as_action_builders_android_boolean_extra(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with IsActionBuilders_AndroidBooleanExtra::{
  as_action_builders_android_boolean_extra,
}

///|
pub impl IsActionBuilders_AndroidExtra for ActionBuilders_AndroidBooleanExtra with fn as_action_builders_android_extra(
  self,
) {
  ActionBuilders_AndroidExtra::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with IsActionBuilders_AndroidExtra::{
  as_action_builders_android_extra,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidBooleanExtra with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidBooleanExtra with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_boolean_extra__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidBooleanExtra", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidBooleanExtra#getFingerprint()>
pub fn ActionBuilders_AndroidBooleanExtra::fingerprint(
  self : ActionBuilders_AndroidBooleanExtra,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_android_boolean_extra__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_android_boolean_extra__to_android_extra_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidBooleanExtra", b"toAndroidExtraProto",
  b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidBooleanExtra#toAndroidExtraProto()>
pub fn ActionBuilders_AndroidBooleanExtra::to_android_extra_proto(
  self : ActionBuilders_AndroidBooleanExtra,
) -> @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra {
  let value = m_action_builders_android_boolean_extra__to_android_extra_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra::from_jobject(obj)
  }
}

///|
let m_action_builders_android_boolean_extra__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidBooleanExtra", b"getValue", b"()Z",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidBooleanExtra#getValue()>
pub fn ActionBuilders_AndroidBooleanExtra::value(
  self : ActionBuilders_AndroidBooleanExtra,
) -> Bool {
  let value = m_action_builders_android_boolean_extra__value.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidBooleanExtra::cast(
  obj : T,
) -> ActionBuilders_AndroidBooleanExtra? {
  @JniRuntime.cast(obj.as_jobject())
}
