///|
/// Builders for actions that can be performed when a user interacts with layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders>
/// java: androidx.wear.protolayout.ActionBuilders
pub struct ActionBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBuilders with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders with fn from_jobject(obj) {
  ActionBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ActionBuilders")
}

///|
pub impl Eq for ActionBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBuilders with Eq::{equal, not_equal}

///|
pub extend ActionBuilders with Hash::{hash_combine, hash}

///|
pub extend ActionBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBuilders {
  fn as_action_builders(Self) -> ActionBuilders
}

///|
pub impl IsActionBuilders for ActionBuilders with fn as_action_builders(self) {
  self
}

///|
pub extend ActionBuilders with IsActionBuilders::{as_action_builders}

///|
pub impl @JavaLang.IsObject for ActionBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBuilders with @JavaLang.IsObject::{as_object}

///|
let m_action_builders__action_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"actionFromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$Action;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$Action;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#actionFromProto(androidx.wear.protolayout.proto.ActionProto.Action,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_Action,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders::action_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_Action {
  let args = m_action_builders__action_from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_action().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders__action_from_proto.invoke_static_obj(args)
  m_action_builders__action_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_Action::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_Action::from_jobject(obj)
  }
}

///|
let m_action_builders__android_extra_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"androidExtraFromProto", b"(Landroidx/wear/protolayout/proto/ActionProto$AndroidExtra;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#androidExtraFromProto(androidx.wear.protolayout.proto.ActionProto.AndroidExtra,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsActionProto_AndroidExtra,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ActionBuilders::android_extra_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ActionBuilders_AndroidExtra {
  let args = m_action_builders__android_extra_from_proto.borrow_args(2)
  let held0 = proto.as_action_proto_android_extra().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_action_builders__android_extra_from_proto.invoke_static_obj(
    args,
  )
  m_action_builders__android_extra_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidExtra::from_jobject(obj)
  }
}

///|
let m_action_builders__boolean_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"booleanExtra", b"(Z)Landroidx/wear/protolayout/ActionBuilders$AndroidBooleanExtra;",
  true,
)

///|
/// Shortcut for building an `AndroidBooleanExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#booleanExtra(boolean)>
pub fn ActionBuilders::boolean_extra(
  value : Bool,
) -> ActionBuilders_AndroidBooleanExtra {
  let args = m_action_builders__boolean_extra.borrow_args(1)
  args.set_bool(0, value)
  let value = m_action_builders__boolean_extra.invoke_static_obj(args)
  m_action_builders__boolean_extra.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidBooleanExtra::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ActionBuilders_AndroidBooleanExtra::from_jobject(obj)
  }
}

///|
let m_action_builders__double_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"doubleExtra", b"(D)Landroidx/wear/protolayout/ActionBuilders$AndroidDoubleExtra;",
  true,
)

///|
/// Shortcut for building an `AndroidDoubleExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#doubleExtra(double)>
pub fn ActionBuilders::double_extra(
  value : Double,
) -> ActionBuilders_AndroidDoubleExtra {
  let args = m_action_builders__double_extra.borrow_args(1)
  args.set_f64(0, value)
  let value = m_action_builders__double_extra.invoke_static_obj(args)
  m_action_builders__double_extra.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidDoubleExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidDoubleExtra::from_jobject(obj)
  }
}

///|
let m_action_builders__int_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"intExtra", b"(I)Landroidx/wear/protolayout/ActionBuilders$AndroidIntExtra;",
  true,
)

///|
/// Shortcut for building an `AndroidIntExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#intExtra(int)>
pub fn ActionBuilders::int_extra(
  value : Int32,
) -> ActionBuilders_AndroidIntExtra {
  let value = m_action_builders__int_extra.invoke_static_obj_i32(value)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidIntExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidIntExtra::from_jobject(obj)
  }
}

///|
let m_action_builders__launch_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"launchAction", b"(Landroid/content/ComponentName;)Landroidx/wear/protolayout/ActionBuilders$LaunchAction;",
  true,
)

///|
/// Shortcut for building a `LaunchAction`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#launchAction(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ActionBuilders::launch_action(
  activity_component_name : T,
) -> ActionBuilders_LaunchAction {
  let value = m_action_builders__launch_action.invoke_static_obj_obj(
    activity_component_name.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LaunchAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LaunchAction::from_jobject(obj)
  }
}

///|
let m_action_builders__launch_action_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"launchAction", b"(Landroid/content/ComponentName;Ljava/util/Map;)Landroidx/wear/protolayout/ActionBuilders$LaunchAction;",
  true,
)

///|
/// Shortcut for building a `LaunchAction` with extras in the launch intent.
/// signature: (Landroid/content/ComponentName;Ljava/util/Map<Ljava/lang/String;Landroidx/wear/protolayout/ActionBuilders$AndroidExtra;>;)Landroidx/wear/protolayout/ActionBuilders$LaunchAction;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#launchAction(android.content.ComponentName,%20java.util.Map)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @JavaUtil.IsMap] ActionBuilders::launch_action_map(
  activity_component_name : T0,
  intent_extras : T1,
) -> ActionBuilders_LaunchAction {
  let args = m_action_builders__launch_action_map.borrow_args(2)
  let held0 = activity_component_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent_extras.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_builders__launch_action_map.invoke_static_obj(args)
  m_action_builders__launch_action_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_LaunchAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_LaunchAction::from_jobject(obj)
  }
}

///|
let m_action_builders__long_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"longExtra", b"(J)Landroidx/wear/protolayout/ActionBuilders$AndroidLongExtra;",
  true,
)

///|
/// Shortcut for building an `AndroidLongExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#longExtra(long)>
pub fn ActionBuilders::long_extra(
  value : Int64,
) -> ActionBuilders_AndroidLongExtra {
  let args = m_action_builders__long_extra.borrow_args(1)
  args.set_i64(0, value)
  let value = m_action_builders__long_extra.invoke_static_obj(args)
  m_action_builders__long_extra.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidLongExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidLongExtra::from_jobject(obj)
  }
}

///|
let m_action_builders__string_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ActionBuilders", b"stringExtra", b"(Ljava/lang/String;)Landroidx/wear/protolayout/ActionBuilders$AndroidStringExtra;",
  true,
)

///|
/// Shortcut for building an `AndroidStringExtra`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ActionBuilders#stringExtra(java.lang.String)>
pub fn ActionBuilders::string_extra(
  value : String,
) -> ActionBuilders_AndroidStringExtra {
  let args = m_action_builders__string_extra.borrow_args(1)
  args.set_string(0, value)
  let value = m_action_builders__string_extra.invoke_static_obj(args)
  args.drop_locals()
  m_action_builders__string_extra.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ActionBuilders_AndroidStringExtra::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActionBuilders_AndroidStringExtra::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBuilders::cast(
  obj : T,
) -> ActionBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
