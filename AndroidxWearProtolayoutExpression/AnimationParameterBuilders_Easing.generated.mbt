///|
/// Interface defining the easing to be used for adjusting an animation's fraction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$Easing
pub struct AnimationParameterBuilders_Easing(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_Easing(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_Easing with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_Easing with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_Easing with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_Easing with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_Easing with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders_Easing with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterBuilders_Easing with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterBuilders_Easing with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_Easing",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_Easing with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterBuilders_Easing {
  fn as_animation_parameter_builders_easing(Self) -> AnimationParameterBuilders_Easing
}

///|
pub impl IsAnimationParameterBuilders_Easing for AnimationParameterBuilders_Easing with fn as_animation_parameter_builders_easing(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_Easing with IsAnimationParameterBuilders_Easing::{
  as_animation_parameter_builders_easing,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_Easing with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_Easing with @JavaLang.IsObject::{
  as_object,
}

///|
let f_animation_parameter_builders_easing__fast_out_linear_in_easing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"FAST_OUT_LINEAR_IN_EASING",
  b"Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#FAST_OUT_LINEAR_IN_EASING>
pub fn AnimationParameterBuilders_Easing::get_fast_out_linear_in_easing() -> AnimationParameterBuilders_Easing {
  match
    f_animation_parameter_builders_easing__fast_out_linear_in_easing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
let f_animation_parameter_builders_easing__fast_out_slow_in_easing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"FAST_OUT_SLOW_IN_EASING",
  b"Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#FAST_OUT_SLOW_IN_EASING>
pub fn AnimationParameterBuilders_Easing::get_fast_out_slow_in_easing() -> AnimationParameterBuilders_Easing {
  match
    f_animation_parameter_builders_easing__fast_out_slow_in_easing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
let f_animation_parameter_builders_easing__linear_out_slow_in_easing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"LINEAR_OUT_SLOW_IN_EASING",
  b"Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#LINEAR_OUT_SLOW_IN_EASING>
pub fn AnimationParameterBuilders_Easing::get_linear_out_slow_in_easing() -> AnimationParameterBuilders_Easing {
  match
    f_animation_parameter_builders_easing__linear_out_slow_in_easing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_easing__cubic_bezier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"cubicBezier",
  b"(FFFF)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;",
  true,
)

///|
/// The cubic polynomial easing that implements third-order Bezier curves.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#cubicBezier(float,%20float,%20float,%20float)>
pub fn AnimationParameterBuilders_Easing::cubic_bezier(
  x1 : Float,
  y1 : Float,
  x2 : Float,
  y2 : Float,
) -> AnimationParameterBuilders_Easing {
  let args = m_animation_parameter_builders_easing__cubic_bezier.borrow_args(4)
  args.set_f32(0, x1)
  args.set_f32(1, y1)
  args.set_f32(2, x2)
  args.set_f32(3, y2)
  let value = m_animation_parameter_builders_easing__cubic_bezier.invoke_static_obj(
    args,
  )
  m_animation_parameter_builders_easing__cubic_bezier.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_easing__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#getFingerprint()>
pub fn AnimationParameterBuilders_Easing::fingerprint(
  self : AnimationParameterBuilders_Easing,
) -> Fingerprint? {
  let value = m_animation_parameter_builders_easing__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_easing__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;",
  true,
)

///|
/// Creates a `Easing` from a byte array generated by `#toEasingByteArray()`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#fromByteArray(byte[])>
pub fn AnimationParameterBuilders_Easing::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> AnimationParameterBuilders_Easing {
  let value = m_animation_parameter_builders_easing__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_easing__to_easing_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"toEasingByteArray",
  b"()[B", false,
)

///|
/// Creates a byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#toEasingByteArray()>
pub fn AnimationParameterBuilders_Easing::to_easing_byte_array(
  self : AnimationParameterBuilders_Easing,
) -> @JniRuntime.JByteArray {
  let value = m_animation_parameter_builders_easing__to_easing_byte_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_easing__to_easing_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing", b"toEasingProto",
  b"()Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$Easing;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing#toEasingProto()>
pub fn AnimationParameterBuilders_Easing::to_easing_proto(
  self : AnimationParameterBuilders_Easing,
) -> @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Easing {
  let value = m_animation_parameter_builders_easing__to_easing_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Easing::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Easing::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_Easing::cast(
  obj : T,
) -> AnimationParameterBuilders_Easing? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.AnimationParameterBuilders$Easing`.
pub fn AnimationParameterBuilders_Easing::implement(
  to_easing_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_Easing raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> AnimationParameterBuilders_Easing raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing"],
    (__sig, _args) => {
      if __sig ==
        "toEasingProto()Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$Easing;" {
        Some(to_easing_proto().as_jobject())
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
  AnimationParameterBuilders_Easing::from_jobject(__proxy)
}
