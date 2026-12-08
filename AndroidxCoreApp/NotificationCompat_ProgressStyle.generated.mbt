///|
/// Helper class for generating large-format notifications that display progress to the user with a highly customizable progress bar with segments, points, a custom tracker icon, and custom
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle>
/// java: androidx.core.app.NotificationCompat$ProgressStyle
pub struct NotificationCompat_ProgressStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_ProgressStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProgressStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$ProgressStyle")
}

///|
pub impl Eq for NotificationCompat_ProgressStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_ProgressStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_ProgressStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_ProgressStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_ProgressStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_ProgressStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_ProgressStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_ProgressStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_ProgressStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_ProgressStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_ProgressStyle {
  fn as_notification_compat_progress_style(Self) -> NotificationCompat_ProgressStyle
}

///|
pub impl IsNotificationCompat_ProgressStyle for NotificationCompat_ProgressStyle with fn as_notification_compat_progress_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_ProgressStyle with IsNotificationCompat_ProgressStyle::{
  as_notification_compat_progress_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_ProgressStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProgressStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_ProgressStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProgressStyle with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_progress_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_ProgressStyle::add_compat_extras(
  self : NotificationCompat_ProgressStyle,
  extras : T,
) -> Unit {
  m_notification_compat_progress_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_progress_style__add_progress_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"addProgressPoint", b"(Landroidx/core/app/NotificationCompat$ProgressStyle$Point;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// Adds another point. Points within a progress bar are used to visualize distinct stages or milestones.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#addProgressPoint(androidx.core.app.NotificationCompat.ProgressStyle.Point)>
pub fn[T : IsNotificationCompat_ProgressStyle_Point] NotificationCompat_ProgressStyle::add_progress_point(
  self : NotificationCompat_ProgressStyle,
  point : T,
) -> NotificationCompat_ProgressStyle? {
  let value = m_notification_compat_progress_style__add_progress_point.invoke_obj_obj(
    self.0,
    point.as_notification_compat_progress_style_point().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_ProgressStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_progress_style__add_progress_segment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"addProgressSegment", b"(Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// Appends a segment to the end of the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#addProgressSegment(androidx.core.app.NotificationCompat.ProgressStyle.Segment)>
pub fn[T : IsNotificationCompat_ProgressStyle_Segment] NotificationCompat_ProgressStyle::add_progress_segment(
  self : NotificationCompat_ProgressStyle,
  segment : T,
) -> NotificationCompat_ProgressStyle? {
  let value = m_notification_compat_progress_style__add_progress_segment.invoke_obj_obj(
    self.0,
    segment.as_notification_compat_progress_style_segment().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_ProgressStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_progress_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_ProgressStyle::apply(
  self : NotificationCompat_ProgressStyle,
  builder : T,
) -> Unit {
  m_notification_compat_progress_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_progress_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getClassName()>
pub fn NotificationCompat_ProgressStyle::class_name(
  self : NotificationCompat_ProgressStyle,
) -> String? {
  let value = m_notification_compat_progress_style__class_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"clearCompatExtraKeys",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_ProgressStyle::clear_compat_extra_keys(
  self : NotificationCompat_ProgressStyle,
  extras : T,
) -> Unit {
  m_notification_compat_progress_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_progress_style__display_custom_view_inline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"displayCustomViewInline",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#displayCustomViewInline()>
pub fn NotificationCompat_ProgressStyle::display_custom_view_inline(
  self : NotificationCompat_ProgressStyle,
) -> Bool {
  let value = m_notification_compat_progress_style__display_custom_view_inline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__is_progress_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"isProgressIndeterminate",
  b"()Z", false,
)

///|
/// Get indeterminate value of the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#isProgressIndeterminate()>
pub fn NotificationCompat_ProgressStyle::is_progress_indeterminate(
  self : NotificationCompat_ProgressStyle,
) -> Bool {
  let value = m_notification_compat_progress_style__is_progress_indeterminate.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__is_styled_by_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"isStyledByProgress", b"()Z",
  false,
)

///|
/// Gets whether the progress bar's style is based on its progress.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#isStyledByProgress()>
pub fn NotificationCompat_ProgressStyle::is_styled_by_progress(
  self : NotificationCompat_ProgressStyle,
) -> Bool {
  let value = m_notification_compat_progress_style__is_styled_by_progress.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#ProgressStyle()>
pub fn NotificationCompat_ProgressStyle::new() -> NotificationCompat_ProgressStyle {
  let made = m_notification_compat_progress_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_progress_style__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgress", b"()I",
  false,
)

///|
/// Gets the progress value of the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgress()>
pub fn NotificationCompat_ProgressStyle::progress(
  self : NotificationCompat_ProgressStyle,
) -> Int32 {
  let value = m_notification_compat_progress_style__progress.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__progress_end_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressEndIcon", b"()Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Gets the progress bar end icon.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressEndIcon()>
pub fn NotificationCompat_ProgressStyle::progress_end_icon(
  self : NotificationCompat_ProgressStyle,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_notification_compat_progress_style__progress_end_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_progress_style__progress_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressMax", b"()I",
  false,
)

///|
/// Gets the sum of the lengths of all Segments in the style, which defines the maximum progress.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressMax()>
pub fn NotificationCompat_ProgressStyle::progress_max(
  self : NotificationCompat_ProgressStyle,
) -> Int32 {
  let value = m_notification_compat_progress_style__progress_max.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_progress_style__progress_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressPoints", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the points that are displayed on the progress bar.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$ProgressStyle$Point;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressPoints()>
pub fn NotificationCompat_ProgressStyle::progress_points(
  self : NotificationCompat_ProgressStyle,
) -> @JavaUtil.List[NotificationCompat_ProgressStyle_Point] {
  let value = m_notification_compat_progress_style__progress_points.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__progress_segments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressSegments",
  b"()Ljava/util/List;", false,
)

///|
/// Gets the segments that define the background layer of the progress bar.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressSegments()>
pub fn NotificationCompat_ProgressStyle::progress_segments(
  self : NotificationCompat_ProgressStyle,
) -> @JavaUtil.List[NotificationCompat_ProgressStyle_Segment] {
  let value = m_notification_compat_progress_style__progress_segments.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__progress_start_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressStartIcon",
  b"()Landroidx/core/graphics/drawable/IconCompat;", false,
)

///|
/// Gets the progress bar start icon.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressStartIcon()>
pub fn NotificationCompat_ProgressStyle::progress_start_icon(
  self : NotificationCompat_ProgressStyle,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_notification_compat_progress_style__progress_start_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_progress_style__progress_tracker_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"getProgressTrackerIcon",
  b"()Landroidx/core/graphics/drawable/IconCompat;", false,
)

///|
/// Gets the progress tracker icon for the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#getProgressTrackerIcon()>
pub fn NotificationCompat_ProgressStyle::progress_tracker_icon(
  self : NotificationCompat_ProgressStyle,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_notification_compat_progress_style__progress_tracker_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_progress_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_ProgressStyle::restore_from_compat_extras(
  self : NotificationCompat_ProgressStyle,
  extras : T,
) -> Unit {
  m_notification_compat_progress_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_progress_style__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgress", b"(I)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// Specifies the progress (in the same units as `Segment#getLength()`) of the tracker along the length of the bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgress(int)>
pub fn NotificationCompat_ProgressStyle::set_progress(
  self : NotificationCompat_ProgressStyle,
  progress : Int32,
) -> NotificationCompat_ProgressStyle {
  let value = m_notification_compat_progress_style__set_progress.invoke_obj_i32(
    self.0,
    progress,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_end_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressEndIcon", b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// An optional square icon that appears at the end of the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressEndIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] NotificationCompat_ProgressStyle::set_progress_end_icon(
  self : NotificationCompat_ProgressStyle,
  end_icon : T?,
) -> NotificationCompat_ProgressStyle {
  let held0 = match end_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon_compat().as_jobject()
  }
  let value = m_notification_compat_progress_style__set_progress_end_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressIndeterminate",
  b"(Z)Landroidx/core/app/NotificationCompat$ProgressStyle;", false,
)

///|
/// Used to indicate an initialization state without a known progress amount.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressIndeterminate(boolean)>
pub fn NotificationCompat_ProgressStyle::set_progress_indeterminate(
  self : NotificationCompat_ProgressStyle,
  indeterminate : Bool,
) -> NotificationCompat_ProgressStyle {
  let args = m_notification_compat_progress_style__set_progress_indeterminate.borrow_args(
    1,
  )
  args.set_bool(0, indeterminate)
  let value = m_notification_compat_progress_style__set_progress_indeterminate.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_progress_style__set_progress_indeterminate.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressPoints", b"(Ljava/util/List;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// Replaces all the progress points.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationCompat$ProgressStyle$Point;>;)Landroidx/core/app/NotificationCompat$ProgressStyle;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressPoints(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationCompat_ProgressStyle::set_progress_points(
  self : NotificationCompat_ProgressStyle,
  points : T,
) -> NotificationCompat_ProgressStyle {
  let value = m_notification_compat_progress_style__set_progress_points.invoke_obj_obj(
    self.0,
    points.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_segments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressSegments",
  b"(Ljava/util/List;)Landroidx/core/app/NotificationCompat$ProgressStyle;", false,
)

///|
/// Sets or replaces the segments of the progress bar.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationCompat$ProgressStyle$Segment;>;)Landroidx/core/app/NotificationCompat$ProgressStyle;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressSegments(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationCompat_ProgressStyle::set_progress_segments(
  self : NotificationCompat_ProgressStyle,
  progress_segments : T,
) -> NotificationCompat_ProgressStyle {
  let value = m_notification_compat_progress_style__set_progress_segments.invoke_obj_obj(
    self.0,
    progress_segments.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_start_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressStartIcon",
  b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// An optional square icon that appears at the start of the progress bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressStartIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] NotificationCompat_ProgressStyle::set_progress_start_icon(
  self : NotificationCompat_ProgressStyle,
  start_icon : T?,
) -> NotificationCompat_ProgressStyle {
  let held0 = match start_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon_compat().as_jobject()
  }
  let value = m_notification_compat_progress_style__set_progress_start_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_progress_tracker_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setProgressTrackerIcon",
  b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/NotificationCompat$ProgressStyle;",
  false,
)

///|
/// An optional icon that can appear as an overlay on the bar at the point of current progress.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setProgressTrackerIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] NotificationCompat_ProgressStyle::set_progress_tracker_icon(
  self : NotificationCompat_ProgressStyle,
  tracker_icon : T?,
) -> NotificationCompat_ProgressStyle {
  let held0 = match tracker_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon_compat().as_jobject()
  }
  let value = m_notification_compat_progress_style__set_progress_tracker_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_progress_style__set_styled_by_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProgressStyle", b"setStyledByProgress",
  b"(Z)Landroidx/core/app/NotificationCompat$ProgressStyle;", false,
)

///|
/// Indicates whether the segments and points will be styled differently based on whether they are behind or ahead of the current progress.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProgressStyle#setStyledByProgress(boolean)>
pub fn NotificationCompat_ProgressStyle::set_styled_by_progress(
  self : NotificationCompat_ProgressStyle,
  enabled : Bool,
) -> NotificationCompat_ProgressStyle {
  let args = m_notification_compat_progress_style__set_styled_by_progress.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_notification_compat_progress_style__set_styled_by_progress.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_progress_style__set_styled_by_progress.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProgressStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_ProgressStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_ProgressStyle::cast(
  obj : T,
) -> NotificationCompat_ProgressStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_ProgressStyle::set_builder(
  self : NotificationCompat_ProgressStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_ProgressStyle::build(
  self : NotificationCompat_ProgressStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_ProgressStyle::make_content_view(
  self : NotificationCompat_ProgressStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_ProgressStyle::make_big_content_view(
  self : NotificationCompat_ProgressStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_ProgressStyle::make_heads_up_content_view(
  self : NotificationCompat_ProgressStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_ProgressStyle::apply_standard_template(
  self : NotificationCompat_ProgressStyle,
  show_small_icon : Bool,
  res_id : Int32,
  fit_in1u : Bool,
) -> @AndroidWidget.RemoteViews {
  self
  .as_notification_compat_style()
  .apply_standard_template(show_small_icon, res_id, fit_in1u)
}

///|
/// Create a bitmap using the given icon together with a color filter created from the given color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#createColoredBitmap(int,%20int)>
pub fn NotificationCompat_ProgressStyle::create_colored_bitmap(
  self : NotificationCompat_ProgressStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_ProgressStyle::build_into_remote_views(
  self : NotificationCompat_ProgressStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
