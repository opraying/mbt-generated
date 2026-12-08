///|
/// A notification style which shows up to 3 metrics when expanded.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle>
/// java: androidx.core.app.NotificationCompat$MetricStyle
pub struct NotificationCompat_MetricStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MetricStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MetricStyle with fn from_jobject(
  obj,
) {
  NotificationCompat_MetricStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_MetricStyle with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$MetricStyle")
}

///|
pub impl Eq for NotificationCompat_MetricStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_MetricStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_MetricStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_MetricStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_MetricStyle with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_MetricStyle with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_MetricStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_MetricStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_MetricStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_MetricStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_MetricStyle {
  fn as_notification_compat_metric_style(Self) -> NotificationCompat_MetricStyle
}

///|
pub impl IsNotificationCompat_MetricStyle for NotificationCompat_MetricStyle with fn as_notification_compat_metric_style(
  self,
) {
  self
}

///|
pub extend NotificationCompat_MetricStyle with IsNotificationCompat_MetricStyle::{
  as_notification_compat_metric_style,
}

///|
pub impl IsNotificationCompat_Style for NotificationCompat_MetricStyle with fn as_notification_compat_style(
  self,
) {
  NotificationCompat_Style::from_jobject(self.0)
}

///|
pub extend NotificationCompat_MetricStyle with IsNotificationCompat_Style::{
  as_notification_compat_style,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_MetricStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_MetricStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#METRIC_INDEX_NONE>
pub const NotificationCompat_MetricStyle_METRIC_INDEX_NONE : Int32 = -1

///|
let m_notification_compat_metric_style__add_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"addCompatExtras", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#addCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MetricStyle::add_compat_extras(
  self : NotificationCompat_MetricStyle,
  extras : T,
) -> Unit {
  m_notification_compat_metric_style__add_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_metric_style__add_metric : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"addMetric", b"(Landroidx/core/app/NotificationCompat$Metric;)Landroidx/core/app/NotificationCompat$MetricStyle;",
  false,
)

///|
/// Adds a `Metric` to this `MetricStyle`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#addMetric(androidx.core.app.NotificationCompat.Metric)>
pub fn[T : IsNotificationCompat_Metric] NotificationCompat_MetricStyle::add_metric(
  self : NotificationCompat_MetricStyle,
  metric : T,
) -> NotificationCompat_MetricStyle? {
  let value = m_notification_compat_metric_style__add_metric.invoke_obj_obj(
    self.0,
    metric.as_notification_compat_metric().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_MetricStyle::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_style__apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"apply", b"(Landroidx/core/app/NotificationBuilderWithBuilderAccessor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#apply(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MetricStyle::apply(
  self : NotificationCompat_MetricStyle,
  builder : T,
) -> Unit {
  m_notification_compat_metric_style__apply.invoke_void_obj(
    self.0,
    builder.as_notification_builder_with_builder_accessor().as_jobject(),
  )
}

///|
let m_notification_compat_metric_style__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#getClassName()>
pub fn NotificationCompat_MetricStyle::class_name(
  self : NotificationCompat_MetricStyle,
) -> String {
  let value = m_notification_compat_metric_style__class_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_metric_style__clear_compat_extra_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"clearCompatExtraKeys", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#clearCompatExtraKeys(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MetricStyle::clear_compat_extra_keys(
  self : NotificationCompat_MetricStyle,
  extras : T,
) -> Unit {
  m_notification_compat_metric_style__clear_compat_extra_keys.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_metric_style__critical_metric : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"getCriticalMetric", b"()Landroidx/core/app/NotificationCompat$Metric;",
  false,
)

///|
/// Returns which, if any, of the metrics is considered the "most important", or `null` if none are.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#getCriticalMetric()>
pub fn NotificationCompat_MetricStyle::critical_metric(
  self : NotificationCompat_MetricStyle,
) -> NotificationCompat_Metric? {
  let value = m_notification_compat_metric_style__critical_metric.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Metric::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_style__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_MetricStyle::equals(
  self : NotificationCompat_MetricStyle,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_style__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_style__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#hashCode()>
pub fn NotificationCompat_MetricStyle::hash_code(
  self : NotificationCompat_MetricStyle,
) -> Int32 {
  let value = m_notification_compat_metric_style__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_metric_style__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"getMetrics", b"()Ljava/util/List;",
  false,
)

///|
/// Returns an immutable view of the list of `Metric` instances in this `MetricStyle`.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$Metric;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#getMetrics()>
pub fn NotificationCompat_MetricStyle::metrics(
  self : NotificationCompat_MetricStyle,
) -> @JavaUtil.List[NotificationCompat_Metric] {
  let value = m_notification_compat_metric_style__metrics.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"<init>", b"()V", false,
)

///|
/// Constructs a new instance of `MetricStyle`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#MetricStyle()>
pub fn NotificationCompat_MetricStyle::new() -> NotificationCompat_MetricStyle {
  let made = m_notification_compat_metric_style__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_MetricStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MetricStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_metric_style__restore_from_compat_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"restoreFromCompatExtras",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#restoreFromCompatExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_MetricStyle::restore_from_compat_extras(
  self : NotificationCompat_MetricStyle,
  extras : T,
) -> Unit {
  m_notification_compat_metric_style__restore_from_compat_extras.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_notification_compat_metric_style__set_critical_metric : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"setCriticalMetric", b"(I)Landroidx/core/app/NotificationCompat$MetricStyle;",
  false,
)

///|
/// Indicates which of the metrics is considered the "most important".
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#setCriticalMetric(int)>
pub fn NotificationCompat_MetricStyle::set_critical_metric(
  self : NotificationCompat_MetricStyle,
  index : Int32,
) -> NotificationCompat_MetricStyle {
  let value = m_notification_compat_metric_style__set_critical_metric.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MetricStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MetricStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_style__set_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"setMetrics", b"(Ljava/util/List;)Landroidx/core/app/NotificationCompat$MetricStyle;",
  false,
)

///|
/// Sets the list of `Metric` instances for this `MetricStyle`, replacing whatever was added before.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationCompat$Metric;>;)Landroidx/core/app/NotificationCompat$MetricStyle;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#setMetrics(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationCompat_MetricStyle::set_metrics(
  self : NotificationCompat_MetricStyle,
  metrics : T,
) -> NotificationCompat_MetricStyle {
  let value = m_notification_compat_metric_style__set_metrics.invoke_obj_obj(
    self.0,
    metrics.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_MetricStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_MetricStyle::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$MetricStyle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.MetricStyle#toString()>
pub fn NotificationCompat_MetricStyle::to_string_(
  self : NotificationCompat_MetricStyle,
) -> String {
  let value = m_notification_compat_metric_style__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_MetricStyle::cast(
  obj : T,
) -> NotificationCompat_MetricStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Link this rich notification style with a notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#setBuilder(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_MetricStyle::set_builder(
  self : NotificationCompat_MetricStyle,
  builder : T,
) -> Unit {
  self.as_notification_compat_style().set_builder(builder)
}

///|
/// If this Style object has been set on a notification builder, this method will build that notification and return it.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#build()>
pub fn NotificationCompat_MetricStyle::build(
  self : NotificationCompat_MetricStyle,
) -> @AndroidApp.Notification? {
  self.as_notification_compat_style().build()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#displayCustomViewInline()>
pub fn NotificationCompat_MetricStyle::display_custom_view_inline(
  self : NotificationCompat_MetricStyle,
) -> Bool {
  self.as_notification_compat_style().display_custom_view_inline()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MetricStyle::make_content_view(
  self : NotificationCompat_MetricStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeBigContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MetricStyle::make_big_content_view(
  self : NotificationCompat_MetricStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_big_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#makeHeadsUpContentView(androidx.core.app.NotificationBuilderWithBuilderAccessor)>
pub fn[T : IsNotificationBuilderWithBuilderAccessor] NotificationCompat_MetricStyle::make_heads_up_content_view(
  self : NotificationCompat_MetricStyle,
  builder : T,
) -> @AndroidWidget.RemoteViews? {
  self.as_notification_compat_style().make_heads_up_content_view(builder)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#applyStandardTemplate(boolean,%20int,%20boolean)>
pub fn NotificationCompat_MetricStyle::apply_standard_template(
  self : NotificationCompat_MetricStyle,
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
pub fn NotificationCompat_MetricStyle::create_colored_bitmap(
  self : NotificationCompat_MetricStyle,
  icon_id : Int32,
  color : Int32,
) -> @AndroidGraphics.Bitmap? {
  self.as_notification_compat_style().create_colored_bitmap(icon_id, color)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Style#buildIntoRemoteViews(android.widget.RemoteViews,%20android.widget.RemoteViews)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_MetricStyle::build_into_remote_views(
  self : NotificationCompat_MetricStyle,
  outer_view : T0,
  inner_view : T1,
) -> Unit {
  self
  .as_notification_compat_style()
  .build_into_remote_views(outer_view, inner_view)
}
