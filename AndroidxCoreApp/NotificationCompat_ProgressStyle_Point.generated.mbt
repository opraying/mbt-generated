///|
/// A point within the progress bar, defining its position and color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point>
/// java: androidx.core.app.NotificationCompat$ProgressStyle$Point
pub struct NotificationCompat_ProgressStyle_Point(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Point with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Point with fn from_jobject(
  obj,
) {
  NotificationCompat_ProgressStyle_Point(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Point with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$ProgressStyle$Point")
}

///|
pub impl Eq for NotificationCompat_ProgressStyle_Point with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_ProgressStyle_Point with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_ProgressStyle_Point with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_ProgressStyle_Point with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_ProgressStyle_Point with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_ProgressStyle_Point with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_ProgressStyle_Point with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_ProgressStyle_Point with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_ProgressStyle_Point",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_ProgressStyle_Point with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_ProgressStyle_Point {
  fn as_notification_compat_progress_style_point(Self) -> NotificationCompat_ProgressStyle_Point
}

///|
pub impl IsNotificationCompat_ProgressStyle_Point for NotificationCompat_ProgressStyle_Point with fn as_notification_compat_progress_style_point(
  self,
) {
  self
}

///|
pub extend NotificationCompat_ProgressStyle_Point with IsNotificationCompat_ProgressStyle_Point::{
  as_notification_compat_progress_style_point,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_ProgressStyle_Point with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProgressStyle_Point with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_progress_style_point__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"getColor", b"()I",
  false,
)

///|
/// Returns the color of this Point.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#getColor()>
pub fn NotificationCompat_ProgressStyle_Point::color(
  self : NotificationCompat_ProgressStyle_Point,
) -> Int32 {
  let value = m_notification_compat_progress_style_point__color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_point__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"getId", b"()I",
  false,
)

///|
/// Optional ID used to uniquely identify the element across updates.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#getId()>
pub fn NotificationCompat_ProgressStyle_Point::id(
  self : NotificationCompat_ProgressStyle_Point,
) -> Int32 {
  let value = m_notification_compat_progress_style_point__id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_point__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"<init>", b"(I)V",
  false,
)

///|
/// Create a point element.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#Point(int)>
pub fn NotificationCompat_ProgressStyle_Point::new(
  position : Int32,
) -> NotificationCompat_ProgressStyle_Point {
  let made = m_notification_compat_progress_style_point__new.invoke_new_i32(
    position,
  )
  match made {
    Some(obj) => NotificationCompat_ProgressStyle_Point::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Point::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_progress_style_point__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"getPosition", b"()I",
  false,
)

///|
/// Gets the position of this Point.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#getPosition()>
pub fn NotificationCompat_ProgressStyle_Point::position(
  self : NotificationCompat_ProgressStyle_Point,
) -> Int32 {
  let value = m_notification_compat_progress_style_point__position.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_point__semantic_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"getSemanticStyle",
  b"()I", false,
)

///|
/// Returns the semantics applied to the Point.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#getSemanticStyle()>
pub fn NotificationCompat_ProgressStyle_Point::semantic_style(
  self : NotificationCompat_ProgressStyle_Point,
) -> Int32 {
  let value = m_notification_compat_progress_style_point__semantic_style.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_point__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"setColor", b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Point;",
  false,
)

///|
/// Optional color of this Point.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#setColor(int)>
pub fn NotificationCompat_ProgressStyle_Point::set_color(
  self : NotificationCompat_ProgressStyle_Point,
  color : Int32,
) -> NotificationCompat_ProgressStyle_Point {
  let value = m_notification_compat_progress_style_point__set_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Point::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Point::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style_point__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"setId", b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Point;",
  false,
)

///|
/// Optional ID used to uniquely identify the element across updates.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#setId(int)>
pub fn NotificationCompat_ProgressStyle_Point::set_id(
  self : NotificationCompat_ProgressStyle_Point,
  id : Int32,
) -> NotificationCompat_ProgressStyle_Point {
  let value = m_notification_compat_progress_style_point__set_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Point::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Point::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style_point__set_semantic_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Point", b"setSemanticStyle",
  b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Point;", false,
)

///|
/// Applies semantics to the Point.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Point#setSemanticStyle(int)>
pub fn NotificationCompat_ProgressStyle_Point::set_semantic_style(
  self : NotificationCompat_ProgressStyle_Point,
  semantic_style : Int32,
) -> NotificationCompat_ProgressStyle_Point {
  let value = m_notification_compat_progress_style_point__set_semantic_style.invoke_obj_i32(
    self.0,
    semantic_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Point::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Point::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_ProgressStyle_Point::cast(
  obj : T,
) -> NotificationCompat_ProgressStyle_Point? {
  @JniRuntime.cast(obj.as_jobject())
}
