///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors>
/// java: androidx.wear.watchface.WatchFaceColors
pub struct WatchFaceColors(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceColors with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColors with fn from_jobject(obj) {
  WatchFaceColors(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColors with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceColors")
}

///|
pub impl Eq for WatchFaceColors with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceColors with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceColors with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceColors with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceColors with Eq::{equal, not_equal}

///|
pub extend WatchFaceColors with Hash::{hash_combine, hash}

///|
pub extend WatchFaceColors with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceColors with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceColors",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceColors with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceColors {
  fn as_watch_face_colors(Self) -> WatchFaceColors
}

///|
pub impl IsWatchFaceColors for WatchFaceColors with fn as_watch_face_colors(
  self,
) {
  self
}

///|
pub extend WatchFaceColors with IsWatchFaceColors::{as_watch_face_colors}

///|
pub impl @JavaLang.IsObject for WatchFaceColors with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceColors with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_colors__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WatchFaceColors::equals(
  self : WatchFaceColors,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_watch_face_colors__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_watch_face_colors__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#hashCode()>
pub fn WatchFaceColors::hash_code(self : WatchFaceColors) -> Int32 {
  let value = m_watch_face_colors__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_watch_face_colors__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"<init>", b"(Landroid/graphics/Color;Landroid/graphics/Color;Landroid/graphics/Color;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#WatchFaceColors(android.graphics.Color,%20android.graphics.Color,%20android.graphics.Color)>
pub fn[
  T0 : @AndroidGraphics.IsColor,
  T1 : @AndroidGraphics.IsColor,
  T2 : @AndroidGraphics.IsColor,
] WatchFaceColors::new(
  primary_color : T0,
  secondary_color : T1,
  tertiary_color : T2,
) -> WatchFaceColors {
  let args = m_watch_face_colors__new.borrow_args(3)
  let held0 = primary_color.as_color().as_jobject()
  args.set_obj(0, held0)
  let held1 = secondary_color.as_color().as_jobject()
  args.set_obj(1, held1)
  let held2 = tertiary_color.as_color().as_jobject()
  args.set_obj(2, held2)
  let made = m_watch_face_colors__new.invoke_new(args)
  m_watch_face_colors__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WatchFaceColors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceColors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_colors__primary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"getPrimaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#getPrimaryColor()>
pub fn WatchFaceColors::primary_color(
  self : WatchFaceColors,
) -> @AndroidGraphics.Color {
  let value = m_watch_face_colors__primary_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_watch_face_colors__secondary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"getSecondaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#getSecondaryColor()>
pub fn WatchFaceColors::secondary_color(
  self : WatchFaceColors,
) -> @AndroidGraphics.Color {
  let value = m_watch_face_colors__secondary_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_watch_face_colors__tertiary_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"getTertiaryColor", b"()Landroid/graphics/Color;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#getTertiaryColor()>
pub fn WatchFaceColors::tertiary_color(
  self : WatchFaceColors,
) -> @AndroidGraphics.Color {
  let value = m_watch_face_colors__tertiary_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Color::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Color::from_jobject(obj)
  }
}

///|
let m_watch_face_colors__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColors", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColors#toString()>
pub fn WatchFaceColors::to_string_(self : WatchFaceColors) -> String {
  let value = m_watch_face_colors__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceColors::cast(
  obj : T,
) -> WatchFaceColors? {
  @JniRuntime.cast(obj.as_jobject())
}
