///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp>
/// java: androidx.wear.watchface.complications.data.ColorRamp
pub struct ColorRamp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorRamp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorRamp with fn from_jobject(obj) {
  ColorRamp(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorRamp with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ColorRamp")
}

///|
pub impl Eq for ColorRamp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorRamp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorRamp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorRamp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorRamp with Eq::{equal, not_equal}

///|
pub extend ColorRamp with Hash::{hash_combine, hash}

///|
pub extend ColorRamp with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorRamp with fn to_repr(self) {
  @debug.Repr::opaque_("ColorRamp", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorRamp with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorRamp {
  fn as_color_ramp(Self) -> ColorRamp
}

///|
pub impl IsColorRamp for ColorRamp with fn as_color_ramp(self) {
  self
}

///|
pub extend ColorRamp with IsColorRamp::{as_color_ramp}

///|
pub impl @JavaLang.IsObject for ColorRamp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorRamp with @JavaLang.IsObject::{as_object}

///|
let m_color_ramp__colors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"getColors", b"()[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#getColors()>
pub fn ColorRamp::colors(self : ColorRamp) -> @JniRuntime.JIntArray {
  let value = m_color_ramp__colors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_color_ramp__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorRamp::equals(
  self : ColorRamp,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_color_ramp__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_color_ramp__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#hashCode()>
pub fn ColorRamp::hash_code(self : ColorRamp) -> Int32 {
  let value = m_color_ramp__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_color_ramp__is_interpolated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"isInterpolated", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#isInterpolated()>
pub fn ColorRamp::is_interpolated(self : ColorRamp) -> Bool {
  let value = m_color_ramp__is_interpolated.invoke_bool_0(self.0)
  value
}

///|
let m_color_ramp__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"<init>", b"([IZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#ColorRamp(int[],%20boolean)>
pub fn ColorRamp::new(
  colors : @JniRuntime.JIntArray,
  interpolated : Bool,
) -> ColorRamp {
  let args = m_color_ramp__new.borrow_args(2)
  let held0 = colors.as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, interpolated)
  let made = m_color_ramp__new.invoke_new(args)
  m_color_ramp__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ColorRamp::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorRamp::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_ramp__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ColorRamp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ColorRamp#toString()>
pub fn ColorRamp::to_string_(self : ColorRamp) -> String {
  let value = m_color_ramp__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorRamp::cast(obj : T) -> ColorRamp? {
  @JniRuntime.cast(obj.as_jobject())
}
