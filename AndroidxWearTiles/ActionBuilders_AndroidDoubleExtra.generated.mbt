///|
/// A double value that can be added to an Android intent's extras.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidDoubleExtra>
/// java: androidx.wear.tiles.ActionBuilders$AndroidDoubleExtra
pub struct ActionBuilders_AndroidDoubleExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidDoubleExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidDoubleExtra with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidDoubleExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidDoubleExtra with fn static_class_name() {
  Some(b"androidx/wear/tiles/ActionBuilders$AndroidDoubleExtra")
}

///|
pub impl Eq for ActionBuilders_AndroidDoubleExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidDoubleExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidDoubleExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidDoubleExtra with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidDoubleExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidDoubleExtra with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidDoubleExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidDoubleExtra {
  fn as_action_builders_android_double_extra(Self) -> ActionBuilders_AndroidDoubleExtra
}

///|
pub impl IsActionBuilders_AndroidDoubleExtra for ActionBuilders_AndroidDoubleExtra with fn as_action_builders_android_double_extra(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with IsActionBuilders_AndroidDoubleExtra::{
  as_action_builders_android_double_extra,
}

///|
pub impl IsActionBuilders_AndroidExtra for ActionBuilders_AndroidDoubleExtra with fn as_action_builders_android_extra(
  self,
) {
  ActionBuilders_AndroidExtra::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with IsActionBuilders_AndroidExtra::{
  as_action_builders_android_extra,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidDoubleExtra with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidDoubleExtra with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_double_extra__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidDoubleExtra", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidDoubleExtra#getFingerprint()>
pub fn ActionBuilders_AndroidDoubleExtra::fingerprint(
  self : ActionBuilders_AndroidDoubleExtra,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_android_double_extra__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_android_double_extra__to_android_extra_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidDoubleExtra", b"toAndroidExtraProto",
  b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidDoubleExtra#toAndroidExtraProto()>
pub fn ActionBuilders_AndroidDoubleExtra::to_android_extra_proto(
  self : ActionBuilders_AndroidDoubleExtra,
) -> @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra {
  let value = m_action_builders_android_double_extra__to_android_extra_proto.invoke_obj_0(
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
let m_action_builders_android_double_extra__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidDoubleExtra", b"getValue", b"()D",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidDoubleExtra#getValue()>
pub fn ActionBuilders_AndroidDoubleExtra::value(
  self : ActionBuilders_AndroidDoubleExtra,
) -> Double {
  let value = m_action_builders_android_double_extra__value.invoke_f64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidDoubleExtra::cast(
  obj : T,
) -> ActionBuilders_AndroidDoubleExtra? {
  @JniRuntime.cast(obj.as_jobject())
}
