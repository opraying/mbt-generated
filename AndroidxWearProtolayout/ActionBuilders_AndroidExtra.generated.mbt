///|
/// Interface defining an item that can be included in the extras of an intent that will be sent to an Android activity.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidExtra>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidExtra
pub struct ActionBuilders_AndroidExtra(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidExtra(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidExtra with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidExtra")
}

///|
pub impl Eq for ActionBuilders_AndroidExtra with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidExtra with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidExtra with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidExtra with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidExtra with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidExtra with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidExtra with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidExtra with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidExtra",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidExtra with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidExtra {
  fn as_action_builders_android_extra(Self) -> ActionBuilders_AndroidExtra
}

///|
pub impl IsActionBuilders_AndroidExtra for ActionBuilders_AndroidExtra with fn as_action_builders_android_extra(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidExtra with IsActionBuilders_AndroidExtra::{
  as_action_builders_android_extra,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidExtra with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidExtra with @JavaLang.IsObject::{as_object}

///|
let m_action_builders_android_extra__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidExtra", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidExtra#getFingerprint()>
pub fn ActionBuilders_AndroidExtra::fingerprint(
  self : ActionBuilders_AndroidExtra,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_android_extra__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_android_extra__to_android_extra_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidExtra", b"toAndroidExtraProto",
  b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidExtra#toAndroidExtraProto()>
pub fn ActionBuilders_AndroidExtra::to_android_extra_proto(
  self : ActionBuilders_AndroidExtra,
) -> @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra {
  let value = m_action_builders_android_extra__to_android_extra_proto.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidExtra::cast(
  obj : T,
) -> ActionBuilders_AndroidExtra? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ActionBuilders$AndroidExtra`.
pub fn ActionBuilders_AndroidExtra::implement(
  to_android_extra_proto~ : () -> @AndroidxWearProtolayoutProto.ActionProto_AndroidExtra raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> ActionBuilders_AndroidExtra raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ActionBuilders$AndroidExtra"],
    (__sig, _args) => {
      if __sig ==
        "toAndroidExtraProto()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;" {
        Some(to_android_extra_proto().as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  ActionBuilders_AndroidExtra::from_jobject(__proxy)
}
