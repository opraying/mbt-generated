///|
/// A double value that can be added to an Android intent's extras.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidDoubleExtra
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
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra")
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
  b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra#getFingerprint()>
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
let m_action_builders_android_double_extra__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra", b"fromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$AndroidDoubleExtra;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra#fromProto(androidx.wear.protolayout.proto.ActionProto.AndroidDoubleExtra,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_AndroidDoubleExtra,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders_AndroidDoubleExtra::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_AndroidDoubleExtra {
  let args = m_action_builders_android_double_extra__from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_android_double_extra().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders_android_double_extra__from_proto.invoke_static_obj(
    args,
  )
  m_action_builders_android_double_extra__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidDoubleExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidDoubleExtra::from_jobject(obj)
  }
}

///|
let m_action_builders_android_double_extra__to_android_extra_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra", b"toAndroidExtraProto",
  b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra#toAndroidExtraProto()>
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
let m_action_builders_android_double_extra__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra#toString()>
pub fn ActionBuilders_AndroidDoubleExtra::to_string_(
  self : ActionBuilders_AndroidDoubleExtra,
) -> String {
  let value = m_action_builders_android_double_extra__to_string_.invoke_string_0(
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
let m_action_builders_android_double_extra__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra", b"getValue", b"()D",
  false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidDoubleExtra#getValue()>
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
