///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle>
/// java: androidx.wear.watchface.WatchFace$OverlayStyle
pub struct WatchFace_OverlayStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace_OverlayStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_OverlayStyle with fn from_jobject(
  obj,
) {
  WatchFace_OverlayStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_OverlayStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace$OverlayStyle")
}

///|
pub impl Eq for WatchFace_OverlayStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_OverlayStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_OverlayStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_OverlayStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_OverlayStyle with Eq::{equal, not_equal}

///|
pub extend WatchFace_OverlayStyle with Hash::{hash_combine, hash}

///|
pub extend WatchFace_OverlayStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace_OverlayStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFace_OverlayStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_OverlayStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace_OverlayStyle {
  fn as_watch_face_overlay_style(Self) -> WatchFace_OverlayStyle
}

///|
pub impl IsWatchFace_OverlayStyle for WatchFace_OverlayStyle with fn as_watch_face_overlay_style(
  self,
) {
  self
}

///|
pub extend WatchFace_OverlayStyle with IsWatchFace_OverlayStyle::{
  as_watch_face_overlay_style,
}

///|
pub impl @JavaLang.IsObject for WatchFace_OverlayStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_OverlayStyle with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_overlay_style__background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"getBackgroundColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#getBackgroundColor()>
pub fn WatchFace_OverlayStyle::background_color(
  self : WatchFace_OverlayStyle,
) -> @AndroidGraphics.Color? {
  let value = m_watch_face_overlay_style__background_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Color::from_jobject(obj))
  }
}

///|
let m_watch_face_overlay_style__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WatchFace_OverlayStyle::equals(
  self : WatchFace_OverlayStyle,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_watch_face_overlay_style__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_watch_face_overlay_style__foreground_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"getForegroundColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#getForegroundColor()>
pub fn WatchFace_OverlayStyle::foreground_color(
  self : WatchFace_OverlayStyle,
) -> @AndroidGraphics.Color? {
  let value = m_watch_face_overlay_style__foreground_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Color::from_jobject(obj))
  }
}

///|
let m_watch_face_overlay_style__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#hashCode()>
pub fn WatchFace_OverlayStyle::hash_code(
  self : WatchFace_OverlayStyle,
) -> Int32 {
  let value = m_watch_face_overlay_style__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_watch_face_overlay_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#OverlayStyle()>
pub fn WatchFace_OverlayStyle::new() -> WatchFace_OverlayStyle {
  let made = m_watch_face_overlay_style__new.invoke_new_0()
  match made {
    Some(obj) => WatchFace_OverlayStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFace_OverlayStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_overlay_style__new_color_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"<init>", b"(Landroid/graphics/Color;Landroid/graphics/Color;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#OverlayStyle(android.graphics.Color,%20android.graphics.Color)>
pub fn[T0 : @AndroidGraphics.IsColor, T1 : @AndroidGraphics.IsColor] WatchFace_OverlayStyle::new_color_color(
  background_color : T0?,
  foreground_color : T1?,
) -> WatchFace_OverlayStyle {
  let args = m_watch_face_overlay_style__new_color_color.borrow_args(2)
  let held0 = match background_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match foreground_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_watch_face_overlay_style__new_color_color.invoke_new(args)
  m_watch_face_overlay_style__new_color_color.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WatchFace_OverlayStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFace_OverlayStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_overlay_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$OverlayStyle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.OverlayStyle#toString()>
pub fn WatchFace_OverlayStyle::to_string_(
  self : WatchFace_OverlayStyle,
) -> String {
  let value = m_watch_face_overlay_style__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace_OverlayStyle::cast(
  obj : T,
) -> WatchFace_OverlayStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
