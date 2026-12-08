///|
/// A launch action to send an intent to an Android activity.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity>
/// java: androidx.wear.protolayout.ActionBuilders$AndroidActivity
pub struct ActionBuilders_AndroidActivity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity with fn from_jobject(
  obj,
) {
  ActionBuilders_AndroidActivity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders_AndroidActivity with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders$AndroidActivity")
}

///|
pub impl Eq for ActionBuilders_AndroidActivity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders_AndroidActivity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders_AndroidActivity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders_AndroidActivity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders_AndroidActivity with Eq::{equal, not_equal}

///|
pub extend ActionBuilders_AndroidActivity with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders_AndroidActivity with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders_AndroidActivity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders_AndroidActivity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders_AndroidActivity with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders_AndroidActivity {
  fn as_action_builders_android_activity(Self) -> ActionBuilders_AndroidActivity
}

///|
pub impl IsActionBuilders_AndroidActivity for ActionBuilders_AndroidActivity with fn as_action_builders_android_activity(
  self,
) {
  self
}

///|
pub extend ActionBuilders_AndroidActivity with IsActionBuilders_AndroidActivity::{
  as_action_builders_android_activity,
}

///|
pub impl @JavaLang.IsObject for ActionBuilders_AndroidActivity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders_AndroidActivity with @JavaLang.IsObject::{as_object}

///|
let m_action_builders_android_activity__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the fully qualified class name (including the package) to send the intent to, for example, "com.example.weather.WeatherOverviewActivity".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#getClassName()>
pub fn ActionBuilders_AndroidActivity::class_name(
  self : ActionBuilders_AndroidActivity,
) -> String {
  let value = m_action_builders_android_activity__class_name.invoke_string_0(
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
let m_action_builders_android_activity__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#getFingerprint()>
pub fn ActionBuilders_AndroidActivity::fingerprint(
  self : ActionBuilders_AndroidActivity,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_action_builders_android_activity__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_action_builders_android_activity__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"fromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$AndroidActivity;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$AndroidActivity;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#fromProto(androidx.wear.protolayout.proto.ActionProto.AndroidActivity,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_AndroidActivity,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders_AndroidActivity::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_AndroidActivity {
  let args = m_action_builders_android_activity__from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_android_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders_android_activity__from_proto.invoke_static_obj(
    args,
  )
  m_action_builders_android_activity__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidActivity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidActivity::from_jobject(obj)
  }
}

///|
let m_action_builders_android_activity__key_to_extra_mapping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"getKeyToExtraMapping",
  b"()Ljava/util/Map;", false,
)

///|
/// Gets the extras to be included in the intent.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#getKeyToExtraMapping()>
pub fn ActionBuilders_AndroidActivity::key_to_extra_mapping(
  self : ActionBuilders_AndroidActivity,
) -> @JavaUtil.Map[@JavaLang.JString, ActionBuilders_AndroidExtra] {
  let value = m_action_builders_android_activity__key_to_extra_mapping.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_action_builders_android_activity__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"getPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Gets the package name to send the intent to, for example, "com.example.weather".
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#getPackageName()>
pub fn ActionBuilders_AndroidActivity::package_name(
  self : ActionBuilders_AndroidActivity,
) -> String {
  let value = m_action_builders_android_activity__package_name.invoke_string_0(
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
let m_action_builders_android_activity__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"toProto", b"()Landroidx/wear/protolayout/proto/ActionProto$AndroidActivity;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#toProto()>
pub fn ActionBuilders_AndroidActivity::to_proto(
  self : ActionBuilders_AndroidActivity,
) -> @AndroidxWearProtolayoutProto.ActionProto_AndroidActivity {
  let value = m_action_builders_android_activity__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ActionProto_AndroidActivity::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ActionProto_AndroidActivity::from_jobject(
        obj,
      )
  }
}

///|
let m_action_builders_android_activity__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders$AndroidActivity", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders.AndroidActivity#toString()>
pub fn ActionBuilders_AndroidActivity::to_string_(
  self : ActionBuilders_AndroidActivity,
) -> String {
  let value = m_action_builders_android_activity__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ActionBuilders_AndroidActivity::cast(
  obj : T,
) -> ActionBuilders_AndroidActivity? {
  @JniRuntime.cast(obj.as_jobject())
}
