///|
/// The repeatable mode to be used for specifying how many times animation will be repeated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$Repeatable
pub struct AnimationParameterBuilders_Repeatable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_Repeatable(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_Repeatable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_Repeatable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_Repeatable with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_Repeatable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_Repeatable with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders_Repeatable with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterBuilders_Repeatable with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterBuilders_Repeatable with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_Repeatable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_Repeatable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterBuilders_Repeatable {
  fn as_animation_parameter_builders_repeatable(Self) -> AnimationParameterBuilders_Repeatable
}

///|
pub impl IsAnimationParameterBuilders_Repeatable for AnimationParameterBuilders_Repeatable with fn as_animation_parameter_builders_repeatable(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_Repeatable with IsAnimationParameterBuilders_Repeatable::{
  as_animation_parameter_builders_repeatable,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_Repeatable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_Repeatable with @JavaLang.IsObject::{
  as_object,
}

///|
let f_animation_parameter_builders_repeatable__infinite_repeatable_with_restart : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"INFINITE_REPEATABLE_WITH_RESTART", b"Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#INFINITE_REPEATABLE_WITH_RESTART>
pub fn AnimationParameterBuilders_Repeatable::get_infinite_repeatable_with_restart() -> AnimationParameterBuilders_Repeatable? {
  match
    f_animation_parameter_builders_repeatable__infinite_repeatable_with_restart.get_static_obj() {
    None => None
    Some(obj) => Some(AnimationParameterBuilders_Repeatable::from_jobject(obj))
  }
}

///|
let f_animation_parameter_builders_repeatable__infinite_repeatable_with_reverse : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"INFINITE_REPEATABLE_WITH_REVERSE", b"Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#INFINITE_REPEATABLE_WITH_REVERSE>
pub fn AnimationParameterBuilders_Repeatable::get_infinite_repeatable_with_reverse() -> AnimationParameterBuilders_Repeatable? {
  match
    f_animation_parameter_builders_repeatable__infinite_repeatable_with_reverse.get_static_obj() {
    None => None
    Some(obj) => Some(AnimationParameterBuilders_Repeatable::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_repeatable__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#getFingerprint()>
pub fn AnimationParameterBuilders_Repeatable::fingerprint(
  self : AnimationParameterBuilders_Repeatable,
) -> Fingerprint? {
  let value = m_animation_parameter_builders_repeatable__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_repeatable__forward_repeat_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"getForwardRepeatOverride", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;",
  false,
)

///|
/// Gets optional custom parameters for the forward passes of animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#getForwardRepeatOverride()>
pub fn AnimationParameterBuilders_Repeatable::forward_repeat_override(
  self : AnimationParameterBuilders_Repeatable,
) -> AnimationParameterBuilders_AnimationParameters? {
  let value = m_animation_parameter_builders_repeatable__forward_repeat_override.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AnimationParameterBuilders_AnimationParameters::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_repeatable__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"fromProto", b"(Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$Repeatable;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#fromProto(androidx.wear.protolayout.expression.proto.AnimationParameterProto.Repeatable,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsAnimationParameterProto_Repeatable,
  T1 : IsFingerprint,
] AnimationParameterBuilders_Repeatable::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> AnimationParameterBuilders_Repeatable {
  let args = m_animation_parameter_builders_repeatable__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_animation_parameter_proto_repeatable().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_animation_parameter_builders_repeatable__from_proto.invoke_static_obj(
    args,
  )
  m_animation_parameter_builders_repeatable__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AnimationParameterBuilders_Repeatable::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_repeatable__has_infinite_iteration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"hasInfiniteIteration", b"()Z", false,
)

///|
/// Returns true if the animation has indefinite repeat.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#hasInfiniteIteration()>
pub fn AnimationParameterBuilders_Repeatable::has_infinite_iteration(
  self : AnimationParameterBuilders_Repeatable,
) -> Bool {
  let value = m_animation_parameter_builders_repeatable__has_infinite_iteration.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_animation_parameter_builders_repeatable__iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"getIterations", b"()I", false,
)

///|
/// Gets the number specifying how many times animation will be repeated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#getIterations()>
pub fn AnimationParameterBuilders_Repeatable::iterations(
  self : AnimationParameterBuilders_Repeatable,
) -> Int32 {
  let value = m_animation_parameter_builders_repeatable__iterations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_animation_parameter_builders_repeatable__repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"getRepeatMode", b"()I", false,
)

///|
/// Gets the repeat mode to specify how animation will behave when repeated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#getRepeatMode()>
pub fn AnimationParameterBuilders_Repeatable::repeat_mode(
  self : AnimationParameterBuilders_Repeatable,
) -> Int32 {
  let value = m_animation_parameter_builders_repeatable__repeat_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_animation_parameter_builders_repeatable__reverse_repeat_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"getReverseRepeatOverride", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;",
  false,
)

///|
/// Gets optional custom parameters for the reverse passes of animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#getReverseRepeatOverride()>
pub fn AnimationParameterBuilders_Repeatable::reverse_repeat_override(
  self : AnimationParameterBuilders_Repeatable,
) -> AnimationParameterBuilders_AnimationParameters? {
  let value = m_animation_parameter_builders_repeatable__reverse_repeat_override.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AnimationParameterBuilders_AnimationParameters::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_repeatable__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"toProto", b"()Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$Repeatable;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#toProto()>
pub fn AnimationParameterBuilders_Repeatable::to_proto(
  self : AnimationParameterBuilders_Repeatable,
) -> @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Repeatable {
  let value = m_animation_parameter_builders_repeatable__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Repeatable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Repeatable::from_jobject(
        obj,
      )
  }
}

///|
let m_animation_parameter_builders_repeatable__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable#toString()>
pub fn AnimationParameterBuilders_Repeatable::to_string_(
  self : AnimationParameterBuilders_Repeatable,
) -> String {
  let value = m_animation_parameter_builders_repeatable__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_Repeatable::cast(
  obj : T,
) -> AnimationParameterBuilders_Repeatable? {
  @JniRuntime.cast(obj.as_jobject())
}
