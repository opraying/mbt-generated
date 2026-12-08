///|
/// Builder class for `Notification` objects.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder>
/// java: android.app.Notification$Builder
pub struct Notification_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_Builder with fn from_jobject(
  obj,
) {
  Notification_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_Builder with fn static_class_name() {
  Some(b"android/app/Notification$Builder")
}

///|
pub impl Eq for Notification_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_Builder with Eq::{equal, not_equal}

///|
pub extend Notification_Builder with Hash::{hash_combine, hash}

///|
pub extend Notification_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_Builder {
  fn as_notification_builder(Self) -> Notification_Builder
}

///|
pub impl IsNotification_Builder for Notification_Builder with fn as_notification_builder(
  self,
) {
  self
}

///|
pub extend Notification_Builder with IsNotification_Builder::{
  as_notification_builder,
}

///|
pub impl @JavaLang.IsObject for Notification_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_Builder with @JavaLang.IsObject::{as_object}

///|
let m_notification_builder__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"addAction", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add an action to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#addAction(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : IsPendingIntent] Notification_Builder::add_action(
  self : Notification_Builder,
  icon : Int32,
  title : T1,
  intent : T2,
) -> Notification_Builder {
  let args = m_notification_builder__add_action.borrow_args(3)
  args.set_i32(0, icon)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_notification_builder__add_action.invoke_obj(self.0, args)
  m_notification_builder__add_action.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__add_action_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"addAction", b"(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add an action to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#addAction(android.app.Notification.Action)>
pub fn[T : IsNotification_Action] Notification_Builder::add_action_action(
  self : Notification_Builder,
  action : T,
) -> Notification_Builder {
  let value = m_notification_builder__add_action_action.invoke_obj_obj(
    self.0,
    action.as_notification_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__add_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"addExtras", b"(Landroid/os/Bundle;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Merge additional metadata into this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#addExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Notification_Builder::add_extras(
  self : Notification_Builder,
  extras : T,
) -> Notification_Builder {
  let value = m_notification_builder__add_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__add_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"addPerson", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a person that is relevant to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#addPerson(java.lang.String)>
pub fn Notification_Builder::add_person(
  self : Notification_Builder,
  uri : String,
) -> Notification_Builder {
  let args = m_notification_builder__add_person.borrow_args(1)
  args.set_string(0, uri)
  let value = m_notification_builder__add_person.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__add_person.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__add_person_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"addPerson", b"(Landroid/app/Person;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a person that is relevant to this notification.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#addPerson(android.app.Person)>
pub fn[T : IsPerson] Notification_Builder::add_person_person(
  self : Notification_Builder,
  person : T,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_builder__add_person_person.invoke_obj_obj(
    self.0,
    person.as_person().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::add_person_person_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_notification_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"build", b"()Landroid/app/Notification;",
  false,
)

///|
/// Combine all of the options that have been set and return a new `Notification` object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#build()>
pub fn Notification_Builder::build(self : Notification_Builder) -> Notification {
  let value = m_notification_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification::from_jobject(obj)
  }
}

///|
let m_notification_builder__create_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"createBigContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews representing the expanded notification layout.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#createBigContentView()>
pub fn Notification_Builder::create_big_content_view(
  self : Notification_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_builder__create_big_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_builder__create_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"createContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews representing the standard notification layout.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#createContentView()>
pub fn Notification_Builder::create_content_view(
  self : Notification_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_builder__create_content_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_builder__create_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"createHeadsUpContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews representing the heads up notification layout.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#createHeadsUpContentView()>
pub fn Notification_Builder::create_heads_up_content_view(
  self : Notification_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_builder__create_heads_up_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_builder__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"extend", b"(Landroid/app/Notification$Extender;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Apply an extender to this notification builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#extend(android.app.Notification.Extender)>
pub fn[T : IsNotification_Extender] Notification_Builder::extend_(
  self : Notification_Builder,
  extender : T,
) -> Notification_Builder {
  let value = m_notification_builder__extend_.invoke_obj_obj(
    self.0,
    extender.as_notification_extender().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Get the current metadata Bundle used by this notification Builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#getExtras()>
pub fn Notification_Builder::extras(
  self : Notification_Builder,
) -> @AndroidOs.Bundle? {
  let value = m_notification_builder__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_notification_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Notification_Builder::new(
  context : T,
) -> Notification_Builder {
  let made = m_notification_builder__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => Notification_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new Builder with the defaults:
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#Builder(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Notification_Builder::new_string(
  context : T,
  channel_id : String,
) -> Notification_Builder {
  let args = m_notification_builder__new_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, channel_id)
  let made = m_notification_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_notification_builder__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Notification_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_builder__notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"getNotification", b"()Landroid/app/Notification;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#getNotification()>
pub fn Notification_Builder::notification(
  self : Notification_Builder,
) -> Notification? {
  let value = m_notification_builder__notification.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification::from_jobject(obj))
  }
}

///|
let m_notification_builder__recover_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"recoverBuilder", b"(Landroid/content/Context;Landroid/app/Notification;)Landroid/app/Notification$Builder;",
  true,
)

///|
/// Creates a Builder from an existing notification so further changes can be made.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#recoverBuilder(android.content.Context,%20android.app.Notification)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsNotification] Notification_Builder::recover_builder(
  context : T0,
  n : T1,
) -> Notification_Builder {
  let args = m_notification_builder__recover_builder.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = n.as_notification().as_jobject()
  args.set_obj(1, held1)
  let value = m_notification_builder__recover_builder.invoke_static_obj(args)
  m_notification_builder__recover_builder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setActions", b"([Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Alter the complete list of actions attached to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setActions(android.app.Notification.Action[])>
pub fn Notification_Builder::set_actions(
  self : Notification_Builder,
  actions : @JniRuntime.JObjectArray[Notification_Action],
) -> Notification_Builder {
  let value = m_notification_builder__set_actions.invoke_obj_obj(
    self.0,
    actions.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_allow_system_generated_contextual_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setAllowSystemGeneratedContextualActions",
  b"(Z)Landroid/app/Notification$Builder;", false,
)

///|
/// Determines whether the platform can generate contextual actions for a notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setAllowSystemGeneratedContextualActions(boolean)>
pub fn Notification_Builder::set_allow_system_generated_contextual_actions(
  self : Notification_Builder,
  allowed : Bool,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_notification_builder__set_allow_system_generated_contextual_actions.borrow_args(
    1,
  )
  args.set_bool(0, allowed)
  let value = m_notification_builder__set_allow_system_generated_contextual_actions.invoke_obj(
    self.0,
    args,
  )
  m_notification_builder__set_allow_system_generated_contextual_actions.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::set_allow_system_generated_contextual_actions_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_builder__set_auto_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setAutoCancel", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Make this notification automatically dismissed when the user touches it.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setAutoCancel(boolean)>
pub fn Notification_Builder::set_auto_cancel(
  self : Notification_Builder,
  auto_cancel : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_auto_cancel.borrow_args(1)
  args.set_bool(0, auto_cancel)
  let value = m_notification_builder__set_auto_cancel.invoke_obj(self.0, args)
  m_notification_builder__set_auto_cancel.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_badge_icon_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setBadgeIconType", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets which icon to display as a badge for this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setBadgeIconType(int)>
pub fn Notification_Builder::set_badge_icon_type(
  self : Notification_Builder,
  icon : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_badge_icon_type.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_bubble_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setBubbleMetadata", b"(Landroid/app/Notification$BubbleMetadata;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets the `BubbleMetadata` that will be used to display app content in a floating window over the existing foreground activity.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setBubbleMetadata(android.app.Notification.BubbleMetadata)>
pub fn[T : IsNotification_BubbleMetadata] Notification_Builder::set_bubble_metadata(
  self : Notification_Builder,
  data : T?,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_notification_bubble_metadata().as_jobject()
  }
  let value = m_notification_builder__set_bubble_metadata.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::set_bubble_metadata_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_builder__set_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setCategory", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the notification category.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setCategory(java.lang.String)>
pub fn Notification_Builder::set_category(
  self : Notification_Builder,
  category : String,
) -> Notification_Builder {
  let args = m_notification_builder__set_category.borrow_args(1)
  args.set_string(0, category)
  let value = m_notification_builder__set_category.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__set_category.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setChannelId", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Specifies the channel the notification should be delivered on.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setChannelId(java.lang.String)>
pub fn Notification_Builder::set_channel_id(
  self : Notification_Builder,
  channel_id : String,
) -> Notification_Builder {
  let args = m_notification_builder__set_channel_id.borrow_args(1)
  args.set_string(0, channel_id)
  let value = m_notification_builder__set_channel_id.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__set_channel_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_chronometer_count_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setChronometerCountDown", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets the Chronometer to count down instead of counting up.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setChronometerCountDown(boolean)>
pub fn Notification_Builder::set_chronometer_count_down(
  self : Notification_Builder,
  count_down : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_chronometer_count_down.borrow_args(1)
  args.set_bool(0, count_down)
  let value = m_notification_builder__set_chronometer_count_down.invoke_obj(
    self.0,
    args,
  )
  m_notification_builder__set_chronometer_count_down.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setColor", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets `Notification#color`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setColor(int)>
pub fn Notification_Builder::set_color(
  self : Notification_Builder,
  argb : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_color.invoke_obj_i32(self.0, argb)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_colorized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setColorized", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set whether this notification should be colorized.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setColorized(boolean)>
pub fn Notification_Builder::set_colorized(
  self : Notification_Builder,
  colorize : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_colorized.borrow_args(1)
  args.set_bool(0, colorize)
  let value = m_notification_builder__set_colorized.invoke_obj(self.0, args)
  m_notification_builder__set_colorized.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setContent", b"(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply a custom RemoteViews to use instead of the platform template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setContent(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] Notification_Builder::set_content(
  self : Notification_Builder,
  views : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_content.invoke_obj_obj(
    self.0,
    views.as_remote_views().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_content_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setContentInfo", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// A small piece of additional information pertaining to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setContentInfo(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_content_info(
  self : Notification_Builder,
  info : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_content_info.invoke_obj_obj(
    self.0,
    info.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setContentIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply a `PendingIntent` to be sent when the notification is clicked.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setContentIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_Builder::set_content_intent(
  self : Notification_Builder,
  intent : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_content_intent.invoke_obj_obj(
    self.0,
    intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_content_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setContentText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the second line of text in the platform notification template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setContentText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_content_text(
  self : Notification_Builder,
  text : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_content_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setContentTitle", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the first line of text in the platform notification template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_content_title(
  self : Notification_Builder,
  title : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_custom_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setCustomBigContentView", b"(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template in the expanded form.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setCustomBigContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] Notification_Builder::set_custom_big_content_view(
  self : Notification_Builder,
  content_view : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_custom_big_content_view.invoke_obj_obj(
    self.0,
    content_view.as_remote_views().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_custom_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setCustomContentView", b"(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setCustomContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] Notification_Builder::set_custom_content_view(
  self : Notification_Builder,
  content_view : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_custom_content_view.invoke_obj_obj(
    self.0,
    content_view.as_remote_views().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_custom_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setCustomHeadsUpContentView", b"(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template in the heads up dialog.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setCustomHeadsUpContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] Notification_Builder::set_custom_heads_up_content_view(
  self : Notification_Builder,
  content_view : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_custom_heads_up_content_view.invoke_obj_obj(
    self.0,
    content_view.as_remote_views().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setDefaults", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set which notification properties will be inherited from system defaults.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setDefaults(int)>
pub fn Notification_Builder::set_defaults(
  self : Notification_Builder,
  defaults : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_defaults.invoke_obj_i32(
    self.0,
    defaults,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setDeleteIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply a `PendingIntent` to send when the notification is cleared explicitly by the user.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_Builder::set_delete_intent(
  self : Notification_Builder,
  intent : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_delete_intent.invoke_obj_obj(
    self.0,
    intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set metadata for this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Notification_Builder::set_extras(
  self : Notification_Builder,
  extras : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_flag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setFlag", b"(IZ)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the value for a notification flag
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setFlag(int,%20boolean)>
pub fn Notification_Builder::set_flag(
  self : Notification_Builder,
  mask : Int32,
  value : Bool,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_builder__set_flag.borrow_args(2)
  args.set_i32(0, mask)
  args.set_bool(1, value)
  let value = m_notification_builder__set_flag.invoke_obj(self.0, args)
  m_notification_builder__set_flag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::set_flag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_builder__set_foreground_service_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setForegroundServiceBehavior", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Specify a desired visibility policy for a Notification associated with a foreground service.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setForegroundServiceBehavior(int)>
pub fn Notification_Builder::set_foreground_service_behavior(
  self : Notification_Builder,
  behavior : Int32,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_builder__set_foreground_service_behavior.invoke_obj_i32(
    self.0,
    behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::set_foreground_service_behavior_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_builder__set_full_screen_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setFullScreenIntent", b"(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// An intent to launch instead of posting the notification to the status bar.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setFullScreenIntent(android.app.PendingIntent,%20boolean)>
pub fn[T : IsPendingIntent] Notification_Builder::set_full_screen_intent(
  self : Notification_Builder,
  intent : T,
  high_priority : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_full_screen_intent.borrow_args(2)
  let held0 = intent.as_pending_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, high_priority)
  let value = m_notification_builder__set_full_screen_intent.invoke_obj(
    self.0,
    args,
  )
  m_notification_builder__set_full_screen_intent.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setGroup", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set this notification to be part of a group of notifications sharing the same key.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setGroup(java.lang.String)>
pub fn Notification_Builder::set_group(
  self : Notification_Builder,
  group_key : String,
) -> Notification_Builder {
  let args = m_notification_builder__set_group.borrow_args(1)
  args.set_string(0, group_key)
  let value = m_notification_builder__set_group.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__set_group.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_group_alert_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setGroupAlertBehavior", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets the group alert behavior for this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setGroupAlertBehavior(int)>
pub fn Notification_Builder::set_group_alert_behavior(
  self : Notification_Builder,
  group_alert_behavior : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_group_alert_behavior.invoke_obj_i32(
    self.0,
    group_alert_behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_group_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setGroupSummary", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set this notification to be the group summary for a group of notifications.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setGroupSummary(boolean)>
pub fn Notification_Builder::set_group_summary(
  self : Notification_Builder,
  is_group_summary : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_group_summary.borrow_args(1)
  args.set_bool(0, is_group_summary)
  let value = m_notification_builder__set_group_summary.invoke_obj(self.0, args)
  m_notification_builder__set_group_summary.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setLargeIcon", b"(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a large icon to the notification content view.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Notification_Builder::set_large_icon(
  self : Notification_Builder,
  b : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_large_icon.invoke_obj_obj(
    self.0,
    b.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_large_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setLargeIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a large icon to the notification content view.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setLargeIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_Builder::set_large_icon_icon(
  self : Notification_Builder,
  icon : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_large_icon_icon.invoke_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_lights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setLights", b"(III)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the desired color for the indicator LED on the device, as well as the blink duty cycle (specified in milliseconds).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setLights(int,%20int,%20int)>
pub fn Notification_Builder::set_lights(
  self : Notification_Builder,
  argb : Int32,
  on_ms : Int32,
  off_ms : Int32,
) -> Notification_Builder {
  let args = m_notification_builder__set_lights.borrow_args(3)
  args.set_i32(0, argb)
  args.set_i32(1, on_ms)
  args.set_i32(2, off_ms)
  let value = m_notification_builder__set_lights.invoke_obj(self.0, args)
  m_notification_builder__set_lights.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_local_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setLocalOnly", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set whether or not this notification should not bridge to other devices.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setLocalOnly(boolean)>
pub fn Notification_Builder::set_local_only(
  self : Notification_Builder,
  local_only : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_local_only.borrow_args(1)
  args.set_bool(0, local_only)
  let value = m_notification_builder__set_local_only.invoke_obj(self.0, args)
  m_notification_builder__set_local_only.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setLocusId", b"(Landroid/content/LocusId;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets the `LocusId` associated with this notification.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setLocusId(android.content.LocusId)>
pub fn[T : @AndroidContent.IsLocusId] Notification_Builder::set_locus_id(
  self : Notification_Builder,
  locus_id : T?,
) -> Notification_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match locus_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locus_id().as_jobject()
  }
  let value = m_notification_builder__set_locus_id.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
pub fn Notification_Builder::set_locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_builder__set_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setNumber", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Sets the number of items this notification represents.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setNumber(int)>
pub fn Notification_Builder::set_number(
  self : Notification_Builder,
  number : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_number.invoke_obj_i32(self.0, number)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_ongoing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setOngoing", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set whether this is an "ongoing" notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setOngoing(boolean)>
pub fn Notification_Builder::set_ongoing(
  self : Notification_Builder,
  ongoing : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_ongoing.borrow_args(1)
  args.set_bool(0, ongoing)
  let value = m_notification_builder__set_ongoing.invoke_obj(self.0, args)
  m_notification_builder__set_ongoing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_only_alert_once : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setOnlyAlertOnce", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set this flag if you would only like the sound, vibrate and ticker to be played if the notification is not already showing.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setOnlyAlertOnce(boolean)>
pub fn Notification_Builder::set_only_alert_once(
  self : Notification_Builder,
  only_alert_once : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_only_alert_once.borrow_args(1)
  args.set_bool(0, only_alert_once)
  let value = m_notification_builder__set_only_alert_once.invoke_obj(
    self.0,
    args,
  )
  m_notification_builder__set_only_alert_once.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setPriority", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the priority of this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setPriority(int)>
pub fn Notification_Builder::set_priority(
  self : Notification_Builder,
  pri : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_priority.invoke_obj_i32(self.0, pri)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setProgress", b"(IIZ)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the progress this notification represents.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setProgress(int,%20int,%20boolean)>
pub fn Notification_Builder::set_progress(
  self : Notification_Builder,
  max : Int32,
  progress : Int32,
  indeterminate : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_progress.borrow_args(3)
  args.set_i32(0, max)
  args.set_i32(1, progress)
  args.set_bool(2, indeterminate)
  let value = m_notification_builder__set_progress.invoke_obj(self.0, args)
  m_notification_builder__set_progress.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_public_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setPublicVersion", b"(Landroid/app/Notification;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Supply a replacement Notification whose contents should be shown in insecure contexts (i.e.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setPublicVersion(android.app.Notification)>
pub fn[T : IsNotification] Notification_Builder::set_public_version(
  self : Notification_Builder,
  n : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_public_version.invoke_obj_obj(
    self.0,
    n.as_notification().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_remote_input_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setRemoteInputHistory", b"([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the remote input history.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setRemoteInputHistory(java.lang.CharSequence[])>
pub fn Notification_Builder::set_remote_input_history(
  self : Notification_Builder,
  text : @JniRuntime.JObjectArray[@JavaLang.CharSequence],
) -> Notification_Builder {
  let value = m_notification_builder__set_remote_input_history.invoke_obj_obj(
    self.0,
    text.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_settings_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSettingsText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Provides text that will appear as a link to your application's settings.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSettingsText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_settings_text(
  self : Notification_Builder,
  text : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_settings_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setShortcutId", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// From Android 11, messaging notifications (those that use `MessagingStyle`) that use this method to link to a published long-lived sharing shortcut may appear in a dedicated Conversation
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setShortcutId(java.lang.String)>
pub fn Notification_Builder::set_shortcut_id(
  self : Notification_Builder,
  shortcut_id : String,
) -> Notification_Builder {
  let args = m_notification_builder__set_shortcut_id.borrow_args(1)
  args.set_string(0, shortcut_id)
  let value = m_notification_builder__set_shortcut_id.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__set_shortcut_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_show_when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setShowWhen", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Control whether the timestamp set with `#setWhen(long) setWhen` is shown in the content view.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setShowWhen(boolean)>
pub fn Notification_Builder::set_show_when(
  self : Notification_Builder,
  show : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_show_when.borrow_args(1)
  args.set_bool(0, show)
  let value = m_notification_builder__set_show_when.invoke_obj(self.0, args)
  m_notification_builder__set_show_when.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_small_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSmallIcon", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the small icon resource, which will be used to represent the notification in the status bar.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSmallIcon(int)>
pub fn Notification_Builder::set_small_icon(
  self : Notification_Builder,
  icon : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_small_icon.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_small_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSmallIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the small icon, which will be used to represent the notification in the status bar and content view (unless overridden there by a `#setLargeIcon(Bitmap) large icon`).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSmallIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] Notification_Builder::set_small_icon_icon(
  self : Notification_Builder,
  icon : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_small_icon_icon.invoke_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_small_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSmallIcon", b"(II)Landroid/app/Notification$Builder;",
  false,
)

///|
/// A variant of `#setSmallIcon(int) setSmallIcon(int)` that takes an additional level parameter for when the icon is a `android.graphics.drawable.LevelListDrawable` LevelListDrawable}.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSmallIcon(int,%20int)>
pub fn Notification_Builder::set_small_icon_int(
  self : Notification_Builder,
  icon : Int32,
  level : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_small_icon_int.invoke_obj_i32_i32(
    self.0,
    icon,
    level,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_sort_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSortKey", b"(Ljava/lang/String;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set a sort key that orders this notification among other notifications from the same package.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSortKey(java.lang.String)>
pub fn Notification_Builder::set_sort_key(
  self : Notification_Builder,
  sort_key : String,
) -> Notification_Builder {
  let args = m_notification_builder__set_sort_key.borrow_args(1)
  args.set_string(0, sort_key)
  let value = m_notification_builder__set_sort_key.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_builder__set_sort_key.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSound", b"(Landroid/net/Uri;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the sound to play.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSound(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Notification_Builder::set_sound(
  self : Notification_Builder,
  sound : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_sound.invoke_obj_obj(
    self.0,
    sound.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_sound_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSound", b"(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the sound to play, along with specific `AudioAttributes audio attributes` to use during playback.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSound(android.net.Uri,%20android.media.AudioAttributes)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidMedia.IsAudioAttributes] Notification_Builder::set_sound_audio_attributes(
  self : Notification_Builder,
  sound : T0,
  audio_attributes : T1,
) -> Notification_Builder {
  let value = m_notification_builder__set_sound_audio_attributes.invoke_obj_obj_obj(
    self.0,
    sound.as_uri().as_jobject(),
    audio_attributes.as_audio_attributes().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_sound_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSound", b"(Landroid/net/Uri;I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the sound to play, along with a specific stream on which to play it.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSound(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Notification_Builder::set_sound_int(
  self : Notification_Builder,
  sound : T,
  stream_type : Int32,
) -> Notification_Builder {
  let args = m_notification_builder__set_sound_int.borrow_args(2)
  let held0 = sound.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, stream_type)
  let value = m_notification_builder__set_sound_int.invoke_obj(self.0, args)
  m_notification_builder__set_sound_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setStyle", b"(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a rich notification style to be applied at build time.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setStyle(android.app.Notification.Style)>
pub fn[T : IsNotification_Style] Notification_Builder::set_style(
  self : Notification_Builder,
  style : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_style.invoke_obj_obj(
    self.0,
    style.as_notification_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setSubText", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// This provides some additional information that is displayed in the notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setSubText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_sub_text(
  self : Notification_Builder,
  text : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_sub_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_ticker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setTicker", b"(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the "ticker" text which is sent to accessibility services.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setTicker(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Notification_Builder::set_ticker(
  self : Notification_Builder,
  ticker_text : T,
) -> Notification_Builder {
  let value = m_notification_builder__set_ticker.invoke_obj_obj(
    self.0,
    ticker_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_ticker_remote_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setTicker", b"(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Obsolete version of `#setTicker(CharSequence)`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setTicker(java.lang.CharSequence,%20android.widget.RemoteViews)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsRemoteViews] Notification_Builder::set_ticker_remote_views(
  self : Notification_Builder,
  ticker_text : T0,
  views : T1,
) -> Notification_Builder {
  let value = m_notification_builder__set_ticker_remote_views.invoke_obj_obj_obj(
    self.0,
    ticker_text.to_char_sequence(),
    views.as_remote_views().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_timeout_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setTimeoutAfter", b"(J)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Specifies a duration in milliseconds after which this notification should be canceled, if it is not already canceled.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setTimeoutAfter(long)>
pub fn Notification_Builder::set_timeout_after(
  self : Notification_Builder,
  duration_ms : Int64,
) -> Notification_Builder {
  let value = m_notification_builder__set_timeout_after.invoke_obj_i64(
    self.0,
    duration_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_uses_chronometer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setUsesChronometer", b"(Z)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Show the `Notification#when` field as a stopwatch.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setUsesChronometer(boolean)>
pub fn Notification_Builder::set_uses_chronometer(
  self : Notification_Builder,
  b : Bool,
) -> Notification_Builder {
  let args = m_notification_builder__set_uses_chronometer.borrow_args(1)
  args.set_bool(0, b)
  let value = m_notification_builder__set_uses_chronometer.invoke_obj(
    self.0,
    args,
  )
  m_notification_builder__set_uses_chronometer.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setVibrate", b"([J)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Set the vibration pattern to use.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setVibrate(long[])>
pub fn Notification_Builder::set_vibrate(
  self : Notification_Builder,
  pattern : @JniRuntime.JLongArray,
) -> Notification_Builder {
  let value = m_notification_builder__set_vibrate.invoke_obj_obj(
    self.0,
    pattern.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setVisibility", b"(I)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Specify the value of `#visibility`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setVisibility(int)>
pub fn Notification_Builder::set_visibility(
  self : Notification_Builder,
  visibility : Int32,
) -> Notification_Builder {
  let value = m_notification_builder__set_visibility.invoke_obj_i32(
    self.0,
    visibility,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__set_when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"setWhen", b"(J)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Add a timestamp pertaining to the notification (usually the time the event occurred).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#setWhen(long)>
pub fn Notification_Builder::set_when(
  self : Notification_Builder,
  when : Int64,
) -> Notification_Builder {
  let value = m_notification_builder__set_when.invoke_obj_i64(self.0, when)
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_Builder::from_jobject(obj)
  }
}

///|
let m_notification_builder__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$Builder", b"getStyle", b"()Landroid/app/Notification$Style;",
  false,
)

///|
/// Returns the style set by `#setStyle(Style)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Notification.Builder#getStyle()>
pub fn Notification_Builder::style(
  self : Notification_Builder,
) -> Notification_Style? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_notification_builder__style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification_Style::from_jobject(obj))
  }
}

///|
pub fn Notification_Builder::style_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_Builder::cast(
  obj : T,
) -> Notification_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
