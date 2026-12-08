///|
/// Builder to construct a `BubbleMetadata` object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder>
/// java: android.app.Notification$BubbleMetadata$Builder
pub struct Notification_BubbleMetadata_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata_Builder with fn from_jobject(
  obj,
) {
  Notification_BubbleMetadata_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_BubbleMetadata_Builder with fn static_class_name() {
  Some(b"android/app/Notification$BubbleMetadata$Builder")
}

///|
pub impl Eq for Notification_BubbleMetadata_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_BubbleMetadata_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_BubbleMetadata_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_BubbleMetadata_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_BubbleMetadata_Builder with Eq::{equal, not_equal}

///|
pub extend Notification_BubbleMetadata_Builder with Hash::{hash_combine, hash}

///|
pub extend Notification_BubbleMetadata_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_BubbleMetadata_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Notification_BubbleMetadata_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_BubbleMetadata_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_BubbleMetadata_Builder {
  fn as_notification_bubble_metadata_builder(Self) -> Notification_BubbleMetadata_Builder
}

///|
pub impl IsNotification_BubbleMetadata_Builder for Notification_BubbleMetadata_Builder with fn as_notification_bubble_metadata_builder(
  self,
) {
  self
}

///|
pub extend Notification_BubbleMetadata_Builder with IsNotification_BubbleMetadata_Builder::{
  as_notification_bubble_metadata_builder,
}

///|
pub impl @JavaLang.IsObject for Notification_BubbleMetadata_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_BubbleMetadata_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_bubble_metadata_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"build", b"()Landroid/app/Notification$BubbleMetadata;",
  false,
)

///|
/// Creates the `BubbleMetadata` defined by this builder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#build()>
pub fn Notification_BubbleMetadata_Builder::build(
  self : Notification_BubbleMetadata_Builder,
) -> Notification_BubbleMetadata raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_BubbleMetadata::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::build_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#Builder()>
pub fn Notification_BubbleMetadata_Builder::new() -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_notification_bubble_metadata_builder__new.invoke_new_0()
  match made {
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__new_pending_intent_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"<init>", b"(Landroid/app/PendingIntent;Landroid/graphics/drawable/Icon;)V",
  false,
)

///|
/// Creates a `BubbleMetadata.Builder` based on the provided intent and icon.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#Builder(android.app.PendingIntent,%20android.graphics.drawable.Icon)>
pub fn[T0 : IsPendingIntent, T1 : @AndroidGraphicsDrawable.IsIcon] Notification_BubbleMetadata_Builder::new_pending_intent_icon(
  intent : T0,
  icon : T1,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_bubble_metadata_builder__new_pending_intent_icon.borrow_args(
    2,
  )
  let held0 = intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = icon.as_icon().as_jobject()
  args.set_obj(1, held1)
  let made = m_notification_bubble_metadata_builder__new_pending_intent_icon.invoke_new(
    args,
  )
  m_notification_bubble_metadata_builder__new_pending_intent_icon.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::new_pending_intent_icon_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_bubble_metadata_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Creates a `BubbleMetadata.Builder` based on a `ShortcutInfo`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#Builder(java.lang.String)>
pub fn Notification_BubbleMetadata_Builder::new_string(
  shortcut_id : String,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_bubble_metadata_builder__new_string.borrow_args(1)
  args.set_string(0, shortcut_id)
  let made = m_notification_bubble_metadata_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_notification_bubble_metadata_builder__new_string.release_args()
  match made {
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::new_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_bubble_metadata_builder__set_auto_expand_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setAutoExpandBubble", b"(Z)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets whether the bubble will be posted in its expanded state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setAutoExpandBubble(boolean)>
pub fn Notification_BubbleMetadata_Builder::set_auto_expand_bubble(
  self : Notification_BubbleMetadata_Builder,
  should_expand : Bool,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_bubble_metadata_builder__set_auto_expand_bubble.borrow_args(
    1,
  )
  args.set_bool(0, should_expand)
  let value = m_notification_bubble_metadata_builder__set_auto_expand_bubble.invoke_obj(
    self.0,
    args,
  )
  m_notification_bubble_metadata_builder__set_auto_expand_bubble.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_auto_expand_bubble_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setDeleteIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets an intent to send when this bubble is explicitly removed by the user.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_BubbleMetadata_Builder::set_delete_intent(
  self : Notification_BubbleMetadata_Builder,
  delete_intent : T?,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match delete_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_bubble_metadata_builder__set_delete_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_delete_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_desired_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setDesiredHeight", b"(I)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the desired height in DPs for the expanded content of the bubble.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setDesiredHeight(int)>
pub fn Notification_BubbleMetadata_Builder::set_desired_height(
  self : Notification_BubbleMetadata_Builder,
  height : Int32,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata_builder__set_desired_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_desired_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_desired_height_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setDesiredHeightResId", b"(I)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the desired height via resId for the expanded content of the bubble.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setDesiredHeightResId(int)>
pub fn Notification_BubbleMetadata_Builder::set_desired_height_res_id(
  self : Notification_BubbleMetadata_Builder,
  height_res_id : Int32,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata_builder__set_desired_height_res_id.invoke_obj_i32(
    self.0,
    height_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_desired_height_res_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the icon for the bubble.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_BubbleMetadata_Builder::set_icon(
  self : Notification_BubbleMetadata_Builder,
  icon : T,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata_builder__set_icon.invoke_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_icon_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Sets the intent for the bubble.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_BubbleMetadata_Builder::set_intent(
  self : Notification_BubbleMetadata_Builder,
  intent : T,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_bubble_metadata_builder__set_intent.invoke_obj_obj(
    self.0,
    intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_intent_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_suppress_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setSuppressNotification",
  b"(Z)Landroid/app/Notification$BubbleMetadata$Builder;", false,
)

///|
/// Sets whether the bubble will be posted without the associated notification in the notification shade.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setSuppressNotification(boolean)>
pub fn Notification_BubbleMetadata_Builder::set_suppress_notification(
  self : Notification_BubbleMetadata_Builder,
  should_suppress_notif : Bool,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_bubble_metadata_builder__set_suppress_notification.borrow_args(
    1,
  )
  args.set_bool(0, should_suppress_notif)
  let value = m_notification_bubble_metadata_builder__set_suppress_notification.invoke_obj(
    self.0,
    args,
  )
  m_notification_bubble_metadata_builder__set_suppress_notification.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_suppress_notification_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_bubble_metadata_builder__set_suppressable_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$BubbleMetadata$Builder", b"setSuppressableBubble", b"(Z)Landroid/app/Notification$BubbleMetadata$Builder;",
  false,
)

///|
/// Indicates whether the bubble should be visually suppressed from the bubble stack if the user is viewing the same content outside of the bubble.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.BubbleMetadata.Builder#setSuppressableBubble(boolean)>
pub fn Notification_BubbleMetadata_Builder::set_suppressable_bubble(
  self : Notification_BubbleMetadata_Builder,
  suppress_bubble : Bool,
) -> Notification_BubbleMetadata_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_notification_bubble_metadata_builder__set_suppressable_bubble.borrow_args(
    1,
  )
  args.set_bool(0, suppress_bubble)
  let value = m_notification_bubble_metadata_builder__set_suppressable_bubble.invoke_obj(
    self.0,
    args,
  )
  m_notification_bubble_metadata_builder__set_suppressable_bubble.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_BubbleMetadata_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => Notification_BubbleMetadata_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_BubbleMetadata_Builder::set_suppressable_bubble_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_BubbleMetadata_Builder::cast(
  obj : T,
) -> Notification_BubbleMetadata_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
