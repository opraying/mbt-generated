///|
/// Interface defining a `Brush` describes how something is drawn on screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.Brush>
/// java: androidx.wear.protolayout.ColorBuilders$Brush
pub struct ColorBuilders_Brush(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush with fn from_jobject(
  obj,
) {
  ColorBuilders_Brush(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_Brush with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$Brush")
}

///|
pub impl Eq for ColorBuilders_Brush with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_Brush with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_Brush with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_Brush with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_Brush with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_Brush with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_Brush with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_Brush with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_Brush",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_Brush with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_Brush {
  fn as_color_builders_brush(Self) -> ColorBuilders_Brush
}

///|
pub impl IsColorBuilders_Brush for ColorBuilders_Brush with fn as_color_builders_brush(
  self,
) {
  self
}

///|
pub extend ColorBuilders_Brush with IsColorBuilders_Brush::{
  as_color_builders_brush,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_Brush with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_Brush with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_brush__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$Brush", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.Brush#getFingerprint()>
pub fn ColorBuilders_Brush::fingerprint(
  self : ColorBuilders_Brush,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_color_builders_brush__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_color_builders_brush__to_brush_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$Brush", b"toBrushProto", b"()Landroidx/wear/protolayout/proto/ColorProto$Brush;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.Brush#toBrushProto()>
pub fn ColorBuilders_Brush::to_brush_proto(
  self : ColorBuilders_Brush,
) -> @AndroidxWearProtolayoutProto.ColorProto_Brush {
  let value = m_color_builders_brush__to_brush_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ColorProto_Brush::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ColorProto_Brush::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_Brush::cast(
  obj : T,
) -> ColorBuilders_Brush? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ColorBuilders$Brush`.
pub fn ColorBuilders_Brush::implement(
  to_brush_proto~ : () -> @AndroidxWearProtolayoutProto.ColorProto_Brush raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> ColorBuilders_Brush raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ColorBuilders$Brush"],
    (__sig, _args) => {
      if __sig ==
        "toBrushProto()Landroidx/wear/protolayout/proto/ColorProto$Brush;" {
        Some(to_brush_proto().as_jobject())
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
  ColorBuilders_Brush::from_jobject(__proxy)
}
