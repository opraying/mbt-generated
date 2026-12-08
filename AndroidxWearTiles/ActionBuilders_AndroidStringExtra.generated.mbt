///|
/// A string value that can be added to an Android intent's extras.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidStringExtra>
/// java: androidx.wear.tiles.ActionBuilders$AndroidStringExtra
pub struct ActionBuilders_AndroidStringExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidStringExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidStringExtra with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidStringExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidStringExtra with fn static_class_name() {
  Some(b"androidx/wear/tiles/ActionBuilders$AndroidStringExtra")
}

///|
pub impl Eq for ActionBuilders_AndroidStringExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidStringExtra with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidStringExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidStringExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidStringExtra with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidStringExtra with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidStringExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidStringExtra with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidStringExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidStringExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidStringExtra {
  fn as_action_builders_android_string_extra(Self) -> ActionBuilders_AndroidStringExtra
}

///|
pub impl IsActionBuilders_AndroidStringExtra for ActionBuilders_AndroidStringExtra with fn as_action_builders_android_string_extra(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidStringExtra with IsActionBuilders_AndroidStringExtra::{
  as_action_builders_android_string_extra,
}

///|
pub impl IsActionBuilders_AndroidExtra for ActionBuilders_AndroidStringExtra with fn as_action_builders_android_extra(
  self,
) {
  ActionBuilders_AndroidExtra::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidStringExtra with IsActionBuilders_AndroidExtra::{
  as_action_builders_android_extra,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidStringExtra with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidStringExtra with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_builders_android_string_extra__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidStringExtra", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidStringExtra#getFingerprint()>
pub fn ActionBuilders_AndroidStringExtra::fingerprint(
  self : ActionBuilders_AndroidStringExtra,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_android_string_extra__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_android_string_extra__to_android_extra_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidStringExtra", b"toAndroidExtraProto",
  b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidStringExtra#toAndroidExtraProto()>
pub fn ActionBuilders_AndroidStringExtra::to_android_extra_proto(
  self : ActionBuilders_AndroidStringExtra,
) -> @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra {
  let value = m_action_builders_android_string_extra__to_android_extra_proto.invoke_obj_0(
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
let m_action_builders_android_string_extra__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActionBuilders$AndroidStringExtra", b"getValue", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the value. Intended for testing purposes only.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActionBuilders.AndroidStringExtra#getValue()>
pub fn ActionBuilders_AndroidStringExtra::value(
  self : ActionBuilders_AndroidStringExtra,
) -> String {
  let value = m_action_builders_android_string_extra__value.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidStringExtra::cast(
  obj : T,
) -> ActionBuilders_AndroidStringExtra? {
  @JniRuntime.cast(obj.as_jobject())
}
