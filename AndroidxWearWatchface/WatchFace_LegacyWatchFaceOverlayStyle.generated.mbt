///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle>
/// java: androidx.wear.watchface.WatchFace$LegacyWatchFaceOverlayStyle
pub struct WatchFace_LegacyWatchFaceOverlayStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFace_LegacyWatchFaceOverlayStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_LegacyWatchFaceOverlayStyle with fn from_jobject(
  obj,
) {
  WatchFace_LegacyWatchFaceOverlayStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFace_LegacyWatchFaceOverlayStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle")
}

///|
pub impl Eq for WatchFace_LegacyWatchFaceOverlayStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFace_LegacyWatchFaceOverlayStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFace_LegacyWatchFaceOverlayStyle with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with Eq::{equal, not_equal}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with Hash::{hash_combine, hash}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFace_LegacyWatchFaceOverlayStyle with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WatchFace_LegacyWatchFaceOverlayStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFace_LegacyWatchFaceOverlayStyle {
  fn as_watch_face_legacy_watch_face_overlay_style(Self) -> WatchFace_LegacyWatchFaceOverlayStyle
}

///|
pub impl IsWatchFace_LegacyWatchFaceOverlayStyle for WatchFace_LegacyWatchFaceOverlayStyle with fn as_watch_face_legacy_watch_face_overlay_style(
  self,
) {
  self
}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with IsWatchFace_LegacyWatchFaceOverlayStyle::{
  as_watch_face_legacy_watch_face_overlay_style,
}

///|
pub impl @JavaLang.IsObject for WatchFace_LegacyWatchFaceOverlayStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFace_LegacyWatchFaceOverlayStyle with @JavaLang.IsObject::{
  as_object,
}

///|
let m_watch_face_legacy_watch_face_overlay_style__accent_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"getAccentColor",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#getAccentColor()>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::accent_color(
  self : WatchFace_LegacyWatchFaceOverlayStyle,
) -> Int32 {
  let value = m_watch_face_legacy_watch_face_overlay_style__accent_color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_watch_face_legacy_watch_face_overlay_style__is_tap_events_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"isTapEventsAccepted",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#isTapEventsAccepted()>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::is_tap_events_accepted(
  self : WatchFace_LegacyWatchFaceOverlayStyle,
) -> Bool {
  let value = m_watch_face_legacy_watch_face_overlay_style__is_tap_events_accepted.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_legacy_watch_face_overlay_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"<init>", b"(IIZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#LegacyWatchFaceOverlayStyle(int,%20int,%20boolean)>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::new(
  view_protection_mode : Int32,
  status_bar_gravity : Int32,
  tap_events_accepted : Bool,
) -> WatchFace_LegacyWatchFaceOverlayStyle {
  let args = m_watch_face_legacy_watch_face_overlay_style__new.borrow_args(3)
  args.set_i32(0, view_protection_mode)
  args.set_i32(1, status_bar_gravity)
  args.set_bool(2, tap_events_accepted)
  let made = m_watch_face_legacy_watch_face_overlay_style__new.invoke_new(args)
  m_watch_face_legacy_watch_face_overlay_style__new.release_args()
  match made {
    Some(obj) => WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_watch_face_legacy_watch_face_overlay_style__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"<init>", b"(IIZI)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#LegacyWatchFaceOverlayStyle(int,%20int,%20boolean,%20int)>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::new_int(
  view_protection_mode : Int32,
  status_bar_gravity : Int32,
  tap_events_accepted : Bool,
  accent_color : Int32,
) -> WatchFace_LegacyWatchFaceOverlayStyle {
  let args = m_watch_face_legacy_watch_face_overlay_style__new_int.borrow_args(
    4,
  )
  args.set_i32(0, view_protection_mode)
  args.set_i32(1, status_bar_gravity)
  args.set_bool(2, tap_events_accepted)
  args.set_i32(3, accent_color)
  let made = m_watch_face_legacy_watch_face_overlay_style__new_int.invoke_new(
    args,
  )
  m_watch_face_legacy_watch_face_overlay_style__new_int.release_args()
  match made {
    Some(obj) => WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFace_LegacyWatchFaceOverlayStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_watch_face_legacy_watch_face_overlay_style__status_bar_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"getStatusBarGravity",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#getStatusBarGravity()>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::status_bar_gravity(
  self : WatchFace_LegacyWatchFaceOverlayStyle,
) -> Int32 {
  let value = m_watch_face_legacy_watch_face_overlay_style__status_bar_gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_watch_face_legacy_watch_face_overlay_style__view_protection_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFace$LegacyWatchFaceOverlayStyle", b"getViewProtectionMode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFace.LegacyWatchFaceOverlayStyle#getViewProtectionMode()>
pub fn WatchFace_LegacyWatchFaceOverlayStyle::view_protection_mode(
  self : WatchFace_LegacyWatchFaceOverlayStyle,
) -> Int32 {
  let value = m_watch_face_legacy_watch_face_overlay_style__view_protection_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFace_LegacyWatchFaceOverlayStyle::cast(
  obj : T,
) -> WatchFace_LegacyWatchFaceOverlayStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
