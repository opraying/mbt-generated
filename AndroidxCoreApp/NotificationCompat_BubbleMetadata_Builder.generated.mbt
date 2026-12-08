///|
/// Builder to construct a `BubbleMetadata` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder>
/// java: androidx.core.app.NotificationCompat$BubbleMetadata$Builder
pub struct NotificationCompat_BubbleMetadata_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata_Builder with fn from_jobject(
  obj,
) {
  NotificationCompat_BubbleMetadata_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata_Builder with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder")
}

///|
pub impl Eq for NotificationCompat_BubbleMetadata_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_BubbleMetadata_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_BubbleMetadata_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_BubbleMetadata_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_BubbleMetadata_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_BubbleMetadata_Builder {
  fn as_notification_compat_bubble_metadata_builder(Self) -> NotificationCompat_BubbleMetadata_Builder
}

///|
pub impl IsNotificationCompat_BubbleMetadata_Builder for NotificationCompat_BubbleMetadata_Builder with fn as_notification_compat_bubble_metadata_builder(
  self,
) {
  self
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with IsNotificationCompat_BubbleMetadata_Builder::{
  as_notification_compat_bubble_metadata_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_BubbleMetadata_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BubbleMetadata_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_bubble_metadata_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"build", b"()Landroidx/core/app/NotificationCompat$BubbleMetadata;",
  false,
)

///|
/// Creates the `BubbleMetadata` defined by this builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#build()>
pub fn NotificationCompat_BubbleMetadata_Builder::build(
  self : NotificationCompat_BubbleMetadata_Builder,
) -> NotificationCompat_BubbleMetadata {
  let value = m_notification_compat_bubble_metadata_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_BubbleMetadata::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#Builder()>
pub fn NotificationCompat_BubbleMetadata_Builder::new() -> NotificationCompat_BubbleMetadata_Builder {
  let made = m_notification_compat_bubble_metadata_builder__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_bubble_metadata_builder__new_pending_intent_icon_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"<init>", b"(Landroid/app/PendingIntent;Landroidx/core/graphics/drawable/IconCompat;)V",
  false,
)

///|
/// Creates a `BubbleMetadata.Builder` based on the provided intent and icon.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#Builder(android.app.PendingIntent,%20androidx.core.graphics.drawable.IconCompat)>
pub fn[
  T0 : @AndroidApp.IsPendingIntent,
  T1 : @AndroidxCoreGraphicsDrawable.IsIconCompat,
] NotificationCompat_BubbleMetadata_Builder::new_pending_intent_icon_compat(
  intent : T0,
  icon : T1,
) -> NotificationCompat_BubbleMetadata_Builder {
  let args = m_notification_compat_bubble_metadata_builder__new_pending_intent_icon_compat.borrow_args(
    2,
  )
  let held0 = intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = icon.as_icon_compat().as_jobject()
  args.set_obj(1, held1)
  let made = m_notification_compat_bubble_metadata_builder__new_pending_intent_icon_compat.invoke_new(
    args,
  )
  m_notification_compat_bubble_metadata_builder__new_pending_intent_icon_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_bubble_metadata_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Creates a `BubbleMetadata.Builder` based on a `ShortcutInfoCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#Builder(java.lang.String)>
pub fn NotificationCompat_BubbleMetadata_Builder::new_string(
  shortcut_id : String,
) -> NotificationCompat_BubbleMetadata_Builder {
  let args = m_notification_compat_bubble_metadata_builder__new_string.borrow_args(
    1,
  )
  args.set_string(0, shortcut_id)
  let made = m_notification_compat_bubble_metadata_builder__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_notification_compat_bubble_metadata_builder__new_string.release_args()
  match made {
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_auto_expand_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setAutoExpandBubble",
  b"(Z)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;", false,
)

///|
/// If set and the app creating the bubble is in the foreground, the bubble will be posted in its expanded state, with the contents of `#getIntent()` in a floating window.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setAutoExpandBubble(boolean)>
pub fn NotificationCompat_BubbleMetadata_Builder::set_auto_expand_bubble(
  self : NotificationCompat_BubbleMetadata_Builder,
  should_expand : Bool,
) -> NotificationCompat_BubbleMetadata_Builder {
  let args = m_notification_compat_bubble_metadata_builder__set_auto_expand_bubble.borrow_args(
    1,
  )
  args.set_bool(0, should_expand)
  let value = m_notification_compat_bubble_metadata_builder__set_auto_expand_bubble.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_bubble_metadata_builder__set_auto_expand_bubble.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setDeleteIntent",
  b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets an optional intent to send when this bubble is explicitly removed by the user.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_BubbleMetadata_Builder::set_delete_intent(
  self : NotificationCompat_BubbleMetadata_Builder,
  delete_intent : T?,
) -> NotificationCompat_BubbleMetadata_Builder {
  let held0 = match delete_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_bubble_metadata_builder__set_delete_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_desired_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setDesiredHeight",
  b"(I)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;", false,
)

///|
/// Sets the desired height in DPs for the app content defined by `#setIntent(PendingIntent)`, this height may not be respected if there is not enough space on the screen or if the provided
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setDesiredHeight(int)>
pub fn NotificationCompat_BubbleMetadata_Builder::set_desired_height(
  self : NotificationCompat_BubbleMetadata_Builder,
  height : Int32,
) -> NotificationCompat_BubbleMetadata_Builder {
  let value = m_notification_compat_bubble_metadata_builder__set_desired_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_desired_height_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setDesiredHeightResId",
  b"(I)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;", false,
)

///|
/// Sets the desired height via resId for the app content defined by `#setIntent(PendingIntent)`, this height may not be respected if there is not enough space on the screen or if the provided
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setDesiredHeightResId(int)>
pub fn NotificationCompat_BubbleMetadata_Builder::set_desired_height_res_id(
  self : NotificationCompat_BubbleMetadata_Builder,
  height_res_id : Int32,
) -> NotificationCompat_BubbleMetadata_Builder {
  let value = m_notification_compat_bubble_metadata_builder__set_desired_height_res_id.invoke_obj_i32(
    self.0,
    height_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setIcon", b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the icon for the bubble.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] NotificationCompat_BubbleMetadata_Builder::set_icon(
  self : NotificationCompat_BubbleMetadata_Builder,
  icon : T,
) -> NotificationCompat_BubbleMetadata_Builder {
  let value = m_notification_compat_bubble_metadata_builder__set_icon.invoke_obj_obj(
    self.0,
    icon.as_icon_compat().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the intent that will be used when the bubble is expanded.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_BubbleMetadata_Builder::set_intent(
  self : NotificationCompat_BubbleMetadata_Builder,
  intent : T,
) -> NotificationCompat_BubbleMetadata_Builder {
  let value = m_notification_compat_bubble_metadata_builder__set_intent.invoke_obj_obj(
    self.0,
    intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_bubble_metadata_builder__set_suppress_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata$Builder", b"setSuppressNotification",
  b"(Z)Landroidx/core/app/NotificationCompat$BubbleMetadata$Builder;", false,
)

///|
/// If set and the app posting the bubble is in the foreground, the bubble will be posted without the associated notification in the notification shade.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata.Builder#setSuppressNotification(boolean)>
pub fn NotificationCompat_BubbleMetadata_Builder::set_suppress_notification(
  self : NotificationCompat_BubbleMetadata_Builder,
  should_suppress_notif : Bool,
) -> NotificationCompat_BubbleMetadata_Builder {
  let args = m_notification_compat_bubble_metadata_builder__set_suppress_notification.borrow_args(
    1,
  )
  args.set_bool(0, should_suppress_notif)
  let value = m_notification_compat_bubble_metadata_builder__set_suppress_notification.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_bubble_metadata_builder__set_suppress_notification.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_BubbleMetadata_Builder::cast(
  obj : T,
) -> NotificationCompat_BubbleMetadata_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
