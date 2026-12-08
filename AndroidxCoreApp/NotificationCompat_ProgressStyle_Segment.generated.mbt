///|
/// A segment of the progress bar, which defines its length and color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment>
/// java: androidx.core.app.NotificationCompat$ProgressStyle$Segment
pub struct NotificationCompat_ProgressStyle_Segment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Segment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Segment with fn from_jobject(
  obj,
) {
  NotificationCompat_ProgressStyle_Segment(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle_Segment with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$ProgressStyle$Segment")
}

///|
pub impl Eq for NotificationCompat_ProgressStyle_Segment with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_ProgressStyle_Segment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_ProgressStyle_Segment with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_ProgressStyle_Segment with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_ProgressStyle_Segment with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_ProgressStyle_Segment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_ProgressStyle_Segment {
  fn as_notification_compat_progress_style_segment(Self) -> NotificationCompat_ProgressStyle_Segment
}

///|
pub impl IsNotificationCompat_ProgressStyle_Segment for NotificationCompat_ProgressStyle_Segment with fn as_notification_compat_progress_style_segment(
  self,
) {
  self
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with IsNotificationCompat_ProgressStyle_Segment::{
  as_notification_compat_progress_style_segment,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_ProgressStyle_Segment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProgressStyle_Segment with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_progress_style_segment__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"getColor", b"()I",
  false,
)

///|
/// Returns the color of this Segment.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#getColor()>
pub fn NotificationCompat_ProgressStyle_Segment::color(
  self : NotificationCompat_ProgressStyle_Segment,
) -> Int32 {
  let value = m_notification_compat_progress_style_segment__color.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_segment__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"getId", b"()I",
  false,
)

///|
/// Gets the id of this Segment.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#getId()>
pub fn NotificationCompat_ProgressStyle_Segment::id(
  self : NotificationCompat_ProgressStyle_Segment,
) -> Int32 {
  let value = m_notification_compat_progress_style_segment__id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_segment__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"getLength", b"()I",
  false,
)

///|
/// The length of this Segment within the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#getLength()>
pub fn NotificationCompat_ProgressStyle_Segment::length(
  self : NotificationCompat_ProgressStyle_Segment,
) -> Int32 {
  let value = m_notification_compat_progress_style_segment__length.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_segment__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"<init>", b"(I)V",
  false,
)

///|
/// Create a segment with a non-zero length.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#Segment(int)>
pub fn NotificationCompat_ProgressStyle_Segment::new(
  length : Int32,
) -> NotificationCompat_ProgressStyle_Segment {
  let made = m_notification_compat_progress_style_segment__new.invoke_new_i32(
    length,
  )
  match made {
    Some(obj) => NotificationCompat_ProgressStyle_Segment::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Segment::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_progress_style_segment__semantic_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"getSemanticStyle",
  b"()I", false,
)

///|
/// Returns the semantics applied to the Segment.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#getSemanticStyle()>
pub fn NotificationCompat_ProgressStyle_Segment::semantic_style(
  self : NotificationCompat_ProgressStyle_Segment,
) -> Int32 {
  let value = m_notification_compat_progress_style_segment__semantic_style.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style_segment__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"setColor", b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;",
  false,
)

///|
/// Optional color of this Segment
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#setColor(int)>
pub fn NotificationCompat_ProgressStyle_Segment::set_color(
  self : NotificationCompat_ProgressStyle_Segment,
  color : Int32,
) -> NotificationCompat_ProgressStyle_Segment {
  let value = m_notification_compat_progress_style_segment__set_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Segment::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Segment::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style_segment__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"setId", b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;",
  false,
)

///|
/// Optional ID used to uniquely identify the element across updates.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#setId(int)>
pub fn NotificationCompat_ProgressStyle_Segment::set_id(
  self : NotificationCompat_ProgressStyle_Segment,
  id : Int32,
) -> NotificationCompat_ProgressStyle_Segment {
  let value = m_notification_compat_progress_style_segment__set_id.invoke_obj_i32(
    self.0,
    id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Segment::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Segment::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style_segment__set_semantic_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle$Segment", b"setSemanticStyle",
  b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;", false,
)

///|
/// Applies semantics to the Segment.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle.Segment#setSemanticStyle(int)>
pub fn NotificationCompat_ProgressStyle_Segment::set_semantic_style(
  self : NotificationCompat_ProgressStyle_Segment,
  semantic_style : Int32,
) -> NotificationCompat_ProgressStyle_Segment {
  let value = m_notification_compat_progress_style_segment__set_semantic_style.invoke_obj_i32(
    self.0,
    semantic_style,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle_Segment::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProgressStyle_Segment::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_ProgressStyle_Segment::cast(
  obj : T,
) -> NotificationCompat_ProgressStyle_Segment? {
  @JniRuntime.cast(obj.as_jobject())
}
