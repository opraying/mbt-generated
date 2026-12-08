///|
/// A class for retrieving accurate display modes for a display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat>
/// java: androidx.core.view.DisplayCompat
pub struct DisplayCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayCompat with fn from_jobject(obj) {
  DisplayCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayCompat with fn static_class_name() {
  Some(b"androidx/core/view/DisplayCompat")
}

///|
pub impl Eq for DisplayCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayCompat with Eq::{equal, not_equal}

///|
pub extend DisplayCompat with Hash::{hash_combine, hash}

///|
pub extend DisplayCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayCompat {
  fn as_display_compat(Self) -> DisplayCompat
}

///|
pub impl IsDisplayCompat for DisplayCompat with fn as_display_compat(self) {
  self
}

///|
pub extend DisplayCompat with IsDisplayCompat::{as_display_compat}

///|
pub impl @JavaLang.IsObject for DisplayCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayCompat with @JavaLang.IsObject::{as_object}

///|
let m_display_compat__get_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat", b"getMode", b"(Landroid/content/Context;Landroid/view/Display;)Landroidx/core/view/DisplayCompat$ModeCompat;",
  true,
)

///|
/// Gets the current display mode of the given display, where the size can be relied on to determine support for 4k on Android TV devices.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat#getMode(android.content.Context,%20android.view.Display)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsDisplay] DisplayCompat::get_mode(
  context : T0,
  display : T1,
) -> DisplayCompat_ModeCompat {
  let args = m_display_compat__get_mode.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let value = m_display_compat__get_mode.invoke_static_obj(args)
  m_display_compat__get_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayCompat_ModeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayCompat_ModeCompat::from_jobject(obj)
  }
}

///|
let m_display_compat__get_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat", b"getRoundedCorner", b"(Landroid/view/Display;I)Landroidx/core/view/RoundedCornerCompat;",
  true,
)

///|
/// Returns the `RoundedCornerCompat` of the given position if there is one.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat#getRoundedCorner(android.view.Display,%20int)>
pub fn[T : @AndroidView.IsDisplay] DisplayCompat::get_rounded_corner(
  display : T,
  position : Int32,
) -> RoundedCornerCompat? {
  let args = m_display_compat__get_rounded_corner.borrow_args(2)
  let held0 = display.as_display().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  let value = m_display_compat__get_rounded_corner.invoke_static_obj(args)
  m_display_compat__get_rounded_corner.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(RoundedCornerCompat::from_jobject(obj))
  }
}

///|
let m_display_compat__get_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat", b"getShape", b"(Landroid/content/Context;Landroid/view/Display;)Landroidx/core/view/DisplayShapeCompat;",
  true,
)

///|
/// Returns the `DisplayShapeCompat` of the given display.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat#getShape(android.content.Context,%20android.view.Display)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsDisplay] DisplayCompat::get_shape(
  context : T0,
  display : T1,
) -> DisplayShapeCompat {
  let args = m_display_compat__get_shape.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let value = m_display_compat__get_shape.invoke_static_obj(args)
  m_display_compat__get_shape.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayShapeCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayShapeCompat::from_jobject(obj)
  }
}

///|
let m_display_compat__get_supported_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DisplayCompat", b"getSupportedModes", b"(Landroid/content/Context;Landroid/view/Display;)[Landroidx/core/view/DisplayCompat$ModeCompat;",
  true,
)

///|
/// Gets the supported modes of the given display where any mode with the same size as the current mode can be relied on to determine support for 4k on Android TV devices.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DisplayCompat#getSupportedModes(android.content.Context,%20android.view.Display)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidView.IsDisplay] DisplayCompat::get_supported_modes(
  context : T0,
  display : T1,
) -> @JniRuntime.JObjectArray[DisplayCompat_ModeCompat] {
  let args = m_display_compat__get_supported_modes.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = display.as_display().as_jobject()
  args.set_obj(1, held1)
  let value = m_display_compat__get_supported_modes.invoke_static_obj(args)
  m_display_compat__get_supported_modes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayCompat::cast(
  obj : T,
) -> DisplayCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
