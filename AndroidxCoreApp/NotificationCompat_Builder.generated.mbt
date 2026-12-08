///|
/// Builder class for `NotificationCompat` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder>
/// java: androidx.core.app.NotificationCompat$Builder
pub struct NotificationCompat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Builder with fn from_jobject(
  obj,
) {
  NotificationCompat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Builder with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Builder")
}

///|
pub impl Eq for NotificationCompat_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Builder with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Builder with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Builder {
  fn as_notification_compat_builder(Self) -> NotificationCompat_Builder
}

///|
pub impl IsNotificationCompat_Builder for NotificationCompat_Builder with fn as_notification_compat_builder(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Builder with IsNotificationCompat_Builder::{
  as_notification_compat_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Builder with @JavaLang.IsObject::{as_object}

///|
let f_notification_compat_builder__m_actions : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"mActions", b"Ljava/util/ArrayList;",
  false,
)

///|
/// signature: Ljava/util/ArrayList<Landroidx/core/app/NotificationCompat$Action;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#mActions>
pub fn NotificationCompat_Builder::get_m_actions(
  self : NotificationCompat_Builder,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  match f_notification_compat_builder__m_actions.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Builder::set_m_actions(
  self : NotificationCompat_Builder,
  value : @JavaUtil.ArrayList[@JniRuntime.JObject],
) -> Unit {
  f_notification_compat_builder__m_actions.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_notification_compat_builder__m_context : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"mContext", b"Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#mContext>
pub fn NotificationCompat_Builder::get_m_context(
  self : NotificationCompat_Builder,
) -> @AndroidContent.Context? {
  match f_notification_compat_builder__m_context.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Builder::set_m_context(
  self : NotificationCompat_Builder,
  value : @AndroidContent.Context,
) -> Unit {
  f_notification_compat_builder__m_context.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_notification_compat_builder__m_people : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"mPeople", b"Ljava/util/ArrayList;",
  false,
)

///|
/// signature: Ljava/util/ArrayList<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#mPeople>
pub fn NotificationCompat_Builder::get_m_people(
  self : NotificationCompat_Builder,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  match f_notification_compat_builder__m_people.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Builder::set_m_people(
  self : NotificationCompat_Builder,
  value : @JavaUtil.ArrayList[@JniRuntime.JObject],
) -> Unit {
  f_notification_compat_builder__m_people.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_notification_compat_builder__m_person_list : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"mPersonList", b"Ljava/util/ArrayList;",
  false,
)

///|
/// signature: Ljava/util/ArrayList<Landroidx/core/app/Person;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#mPersonList>
pub fn NotificationCompat_Builder::get_m_person_list(
  self : NotificationCompat_Builder,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  match f_notification_compat_builder__m_person_list.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
pub fn NotificationCompat_Builder::set_m_person_list(
  self : NotificationCompat_Builder,
  value : @JavaUtil.ArrayList[@JniRuntime.JObject],
) -> Unit {
  f_notification_compat_builder__m_person_list.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_notification_compat_builder__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addAction", b"(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add an action to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addAction(androidx.core.app.NotificationCompat.Action)>
pub fn[T : IsNotificationCompat_Action] NotificationCompat_Builder::add_action(
  self : NotificationCompat_Builder,
  action : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__add_action.invoke_obj_obj(
    self.0,
    action.as_notification_compat_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_action_int_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addAction", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add an action to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addAction(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidApp.IsPendingIntent] NotificationCompat_Builder::add_action_int_char_sequence_pending_intent(
  self : NotificationCompat_Builder,
  icon : Int32,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__add_action_int_char_sequence_pending_intent.borrow_args(
    3,
  )
  args.set_i32(0, icon)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_notification_compat_builder__add_action_int_char_sequence_pending_intent.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__add_action_int_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addExtras", b"(Landroid/os/Bundle;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Merge additional metadata into this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Builder::add_extras(
  self : NotificationCompat_Builder,
  extras : T?,
) -> NotificationCompat_Builder {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_notification_compat_builder__add_extras.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_invisible_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addInvisibleAction", b"(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add an invisible action to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addInvisibleAction(androidx.core.app.NotificationCompat.Action)>
pub fn[T : IsNotificationCompat_Action] NotificationCompat_Builder::add_invisible_action(
  self : NotificationCompat_Builder,
  action : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__add_invisible_action.invoke_obj_obj(
    self.0,
    action.as_notification_compat_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_invisible_action_int_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addInvisibleAction", b"(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add an invisible action to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addInvisibleAction(int,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidApp.IsPendingIntent] NotificationCompat_Builder::add_invisible_action_int_char_sequence_pending_intent(
  self : NotificationCompat_Builder,
  icon : Int32,
  title : T1,
  intent : T2?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__add_invisible_action_int_char_sequence_pending_intent.borrow_args(
    3,
  )
  args.set_i32(0, icon)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_notification_compat_builder__add_invisible_action_int_char_sequence_pending_intent.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__add_invisible_action_int_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addPerson", b"(Landroidx/core/app/Person;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add a person that is relevant to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addPerson(androidx.core.app.Person)>
pub fn[T : IsPerson] NotificationCompat_Builder::add_person(
  self : NotificationCompat_Builder,
  person : T?,
) -> NotificationCompat_Builder {
  let held0 = match person {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_person().as_jobject()
  }
  let value = m_notification_compat_builder__add_person.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__add_person_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"addPerson", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add a person that is relevant to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#addPerson(java.lang.String)>
pub fn NotificationCompat_Builder::add_person_string(
  self : NotificationCompat_Builder,
  uri : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__add_person_string.borrow_args(1)
  args.set_string_opt(0, uri)
  let value = m_notification_compat_builder__add_person_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__add_person_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getBigContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getBigContentView()>
pub fn NotificationCompat_Builder::big_content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__big_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__bubble_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getBubbleMetadata", b"()Landroidx/core/app/NotificationCompat$BubbleMetadata;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getBubbleMetadata()>
pub fn NotificationCompat_Builder::bubble_metadata(
  self : NotificationCompat_Builder,
) -> NotificationCompat_BubbleMetadata? {
  let value = m_notification_compat_builder__bubble_metadata.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_BubbleMetadata::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"build", b"()Landroid/app/Notification;",
  false,
)

///|
/// Combine all of the options that have been set and return a new `Notification` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#build()>
pub fn NotificationCompat_Builder::build(
  self : NotificationCompat_Builder,
) -> @AndroidApp.Notification {
  let value = m_notification_compat_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Notification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Notification::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__clear_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"clearActions", b"()Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Clear any actions added via `#addAction`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#clearActions()>
pub fn NotificationCompat_Builder::clear_actions(
  self : NotificationCompat_Builder,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__clear_actions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__clear_invisible_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"clearInvisibleActions", b"()Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Clear any invisible actions added via `#addInvisibleAction`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#clearInvisibleActions()>
pub fn NotificationCompat_Builder::clear_invisible_actions(
  self : NotificationCompat_Builder,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__clear_invisible_actions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__clear_people : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"clearPeople", b"()Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Clear any people added via either `#addPerson(Person)` or `#addPerson(String)`
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#clearPeople()>
pub fn NotificationCompat_Builder::clear_people(
  self : NotificationCompat_Builder,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__clear_people.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getColor", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getColor()>
pub fn NotificationCompat_Builder::color(
  self : NotificationCompat_Builder,
) -> Int32 {
  let value = m_notification_compat_builder__color.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_builder__content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getContentView()>
pub fn NotificationCompat_Builder::content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__content_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__create_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"createBigContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews for the final big notification layout.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#createBigContentView()>
pub fn NotificationCompat_Builder::create_big_content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__create_big_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__create_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"createContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews for the final notification layout.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#createContentView()>
pub fn NotificationCompat_Builder::create_content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__create_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__create_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"createHeadsUpContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Construct a RemoteViews for the final heads-up notification layout.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#createHeadsUpContentView()>
pub fn NotificationCompat_Builder::create_heads_up_content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__create_heads_up_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"extend", b"(Landroidx/core/app/NotificationCompat$Extender;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Apply an extender to this notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#extend(androidx.core.app.NotificationCompat.Extender)>
pub fn[T : IsNotificationCompat_Extender] NotificationCompat_Builder::extend_(
  self : NotificationCompat_Builder,
  extender : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__extend_.invoke_obj_obj(
    self.0,
    extender.as_notification_compat_extender().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Get the current metadata Bundle used by this notification Builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getExtras()>
pub fn NotificationCompat_Builder::extras(
  self : NotificationCompat_Builder,
) -> @AndroidOs.Bundle {
  let value = m_notification_compat_builder__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__foreground_service_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getForegroundServiceBehavior",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getForegroundServiceBehavior()>
pub fn NotificationCompat_Builder::foreground_service_behavior(
  self : NotificationCompat_Builder,
) -> Int32 {
  let value = m_notification_compat_builder__foreground_service_behavior.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_builder__heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getHeadsUpContentView", b"()Landroid/widget/RemoteViews;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getHeadsUpContentView()>
pub fn NotificationCompat_Builder::heads_up_content_view(
  self : NotificationCompat_Builder,
) -> @AndroidWidget.RemoteViews? {
  let value = m_notification_compat_builder__heads_up_content_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.RemoteViews::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__limit_char_sequence_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"limitCharSequenceLength", b"(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#limitCharSequenceLength(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::limit_char_sequence_length(
  cs : T,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_builder__limit_char_sequence_length.invoke_static_obj_obj(
    cs.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] NotificationCompat_Builder::new(
  context : T,
) -> NotificationCompat_Builder {
  let made = m_notification_compat_builder__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_builder__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"<init>", b"(Landroid/content/Context;Landroid/app/Notification;)V",
  false,
)

///|
/// Creates a NotificationCompat.Builder which can be used to build a notification that is equivalent to the given one, such that updates can be made to an existing notification with the
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#Builder(android.content.Context,%20android.app.Notification)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidApp.IsNotification] NotificationCompat_Builder::new_notification(
  context : T0,
  notification : T1,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__new_notification.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  let made = m_notification_compat_builder__new_notification.invoke_new(args)
  m_notification_compat_builder__new_notification.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Constructor. Automatically sets the when field to `System#currentTimeMillis()` System.currentTimeMillis()} and the audio stream to the `Notification#STREAM_DEFAULT`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#Builder(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] NotificationCompat_Builder::new_string(
  context : T,
  channel_id : String,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__new_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, channel_id)
  let made = m_notification_compat_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_notification_compat_builder__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_builder__notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getNotification", b"()Landroid/app/Notification;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getNotification()>
pub fn NotificationCompat_Builder::notification(
  self : NotificationCompat_Builder,
) -> @AndroidApp.Notification {
  let value = m_notification_compat_builder__notification.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Notification::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Notification::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getPriority", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getPriority()>
pub fn NotificationCompat_Builder::priority(
  self : NotificationCompat_Builder,
) -> Int32 {
  let value = m_notification_compat_builder__priority.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_builder__set_allow_system_generated_contextual_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setAllowSystemGeneratedContextualActions",
  b"(Z)Landroidx/core/app/NotificationCompat$Builder;", false,
)

///|
/// Determines whether the platform can generate contextual actions for a notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setAllowSystemGeneratedContextualActions(boolean)>
pub fn NotificationCompat_Builder::set_allow_system_generated_contextual_actions(
  self : NotificationCompat_Builder,
  allowed : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_allow_system_generated_contextual_actions.borrow_args(
    1,
  )
  args.set_bool(0, allowed)
  let value = m_notification_compat_builder__set_allow_system_generated_contextual_actions.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_allow_system_generated_contextual_actions.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_auto_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setAutoCancel", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Setting this flag will make it so the notification is automatically canceled when the user clicks it in the panel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setAutoCancel(boolean)>
pub fn NotificationCompat_Builder::set_auto_cancel(
  self : NotificationCompat_Builder,
  auto_cancel : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_auto_cancel.borrow_args(1)
  args.set_bool(0, auto_cancel)
  let value = m_notification_compat_builder__set_auto_cancel.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_auto_cancel.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_badge_icon_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setBadgeIconType", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets which icon to display as a badge for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setBadgeIconType(int)>
pub fn NotificationCompat_Builder::set_badge_icon_type(
  self : NotificationCompat_Builder,
  icon : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_badge_icon_type.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_bubble_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setBubbleMetadata", b"(Landroidx/core/app/NotificationCompat$BubbleMetadata;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the `BubbleMetadata` that will be used to display app content in a floating window over the existing foreground activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setBubbleMetadata(androidx.core.app.NotificationCompat.BubbleMetadata)>
pub fn[T : IsNotificationCompat_BubbleMetadata] NotificationCompat_Builder::set_bubble_metadata(
  self : NotificationCompat_Builder,
  data : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_bubble_metadata.invoke_obj_obj(
    self.0,
    data.as_notification_compat_bubble_metadata().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_category : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setCategory", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the notification category.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setCategory(java.lang.String)>
pub fn NotificationCompat_Builder::set_category(
  self : NotificationCompat_Builder,
  category : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_category.borrow_args(1)
  args.set_string_opt(0, category)
  let value = m_notification_compat_builder__set_category.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__set_category.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setChannelId", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Specifies the channel the notification should be delivered on.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setChannelId(java.lang.String)>
pub fn NotificationCompat_Builder::set_channel_id(
  self : NotificationCompat_Builder,
  channel_id : String,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_channel_id.borrow_args(1)
  args.set_string(0, channel_id)
  let value = m_notification_compat_builder__set_channel_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__set_channel_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_chronometer_count_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setChronometerCountDown", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the Chronometer to count down instead of counting up.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setChronometerCountDown(boolean)>
pub fn NotificationCompat_Builder::set_chronometer_count_down(
  self : NotificationCompat_Builder,
  counts_down : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_chronometer_count_down.borrow_args(
    1,
  )
  args.set_bool(0, counts_down)
  let value = m_notification_compat_builder__set_chronometer_count_down.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_chronometer_count_down.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setColor", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets `Notification#color`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setColor(int)>
pub fn NotificationCompat_Builder::set_color(
  self : NotificationCompat_Builder,
  argb : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_color.invoke_obj_i32(
    self.0,
    argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_colorized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setColorized", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set whether this notification should be colorized.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setColorized(boolean)>
pub fn NotificationCompat_Builder::set_colorized(
  self : NotificationCompat_Builder,
  colorize : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_colorized.borrow_args(1)
  args.set_bool(0, colorize)
  let value = m_notification_compat_builder__set_colorized.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_colorized.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setContent", b"(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply a custom RemoteViews to use instead of the standard one.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setContent(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] NotificationCompat_Builder::set_content(
  self : NotificationCompat_Builder,
  views : T?,
) -> NotificationCompat_Builder {
  let held0 = match views {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  let value = m_notification_compat_builder__set_content.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_content_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setContentInfo", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// A small piece of additional information pertaining to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setContentInfo(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_content_info(
  self : NotificationCompat_Builder,
  info : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_content_info.invoke_obj_obj(
    self.0,
    info.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setContentIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply a `PendingIntent` to send when the notification is clicked.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setContentIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_Builder::set_content_intent(
  self : NotificationCompat_Builder,
  intent : T?,
) -> NotificationCompat_Builder {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_builder__set_content_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_content_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setContentText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the text (second row) of the notification, in a standard notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setContentText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_content_text(
  self : NotificationCompat_Builder,
  text : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_content_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_content_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setContentTitle", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the title (first row) of the notification, in a standard notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setContentTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_content_title(
  self : NotificationCompat_Builder,
  title : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_content_title.invoke_obj_obj(
    self.0,
    title.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_custom_big_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setCustomBigContentView", b"(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template in the expanded form.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setCustomBigContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] NotificationCompat_Builder::set_custom_big_content_view(
  self : NotificationCompat_Builder,
  content_view : T?,
) -> NotificationCompat_Builder {
  let held0 = match content_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  let value = m_notification_compat_builder__set_custom_big_content_view.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_custom_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setCustomContentView", b"(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setCustomContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] NotificationCompat_Builder::set_custom_content_view(
  self : NotificationCompat_Builder,
  content_view : T?,
) -> NotificationCompat_Builder {
  let held0 = match content_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  let value = m_notification_compat_builder__set_custom_content_view.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_custom_heads_up_content_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setCustomHeadsUpContentView",
  b"(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply custom RemoteViews to use instead of the platform template in the heads up dialog.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setCustomHeadsUpContentView(android.widget.RemoteViews)>
pub fn[T : @AndroidWidget.IsRemoteViews] NotificationCompat_Builder::set_custom_heads_up_content_view(
  self : NotificationCompat_Builder,
  content_view : T?,
) -> NotificationCompat_Builder {
  let held0 = match content_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  let value = m_notification_compat_builder__set_custom_heads_up_content_view.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setDefaults", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the default notification options that will be used.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setDefaults(int)>
pub fn NotificationCompat_Builder::set_defaults(
  self : NotificationCompat_Builder,
  defaults : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_defaults.invoke_obj_i32(
    self.0,
    defaults,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setDeleteIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply a `PendingIntent` to send when the notification is cleared by the user directly from the notification panel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setDeleteIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_Builder::set_delete_intent(
  self : NotificationCompat_Builder,
  intent : T?,
) -> NotificationCompat_Builder {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_builder__set_delete_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set metadata for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] NotificationCompat_Builder::set_extras(
  self : NotificationCompat_Builder,
  extras : T?,
) -> NotificationCompat_Builder {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_notification_compat_builder__set_extras.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_foreground_service_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setForegroundServiceBehavior",
  b"(I)Landroidx/core/app/NotificationCompat$Builder;", false,
)

///|
/// Specify a desired visibility policy for a Notification associated with a foreground service.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setForegroundServiceBehavior(int)>
pub fn NotificationCompat_Builder::set_foreground_service_behavior(
  self : NotificationCompat_Builder,
  behavior : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_foreground_service_behavior.invoke_obj_i32(
    self.0,
    behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_full_screen_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setFullScreenIntent", b"(Landroid/app/PendingIntent;Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// An intent to launch instead of posting the notification to the status bar.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setFullScreenIntent(android.app.PendingIntent,%20boolean)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_Builder::set_full_screen_intent(
  self : NotificationCompat_Builder,
  intent : T?,
  high_priority : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_full_screen_intent.borrow_args(
    2,
  )
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_bool(1, high_priority)
  let value = m_notification_compat_builder__set_full_screen_intent.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_full_screen_intent.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setGroup", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set this notification to be part of a group of notifications sharing the same key.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setGroup(java.lang.String)>
pub fn NotificationCompat_Builder::set_group(
  self : NotificationCompat_Builder,
  group_key : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_group.borrow_args(1)
  args.set_string_opt(0, group_key)
  let value = m_notification_compat_builder__set_group.invoke_obj(self.0, args)
  args.drop_locals()
  m_notification_compat_builder__set_group.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_group_alert_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setGroupAlertBehavior", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the group alert behavior for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setGroupAlertBehavior(int)>
pub fn NotificationCompat_Builder::set_group_alert_behavior(
  self : NotificationCompat_Builder,
  group_alert_behavior : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_group_alert_behavior.invoke_obj_i32(
    self.0,
    group_alert_behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_group_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setGroupSummary", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set this notification to be the group summary for a group of notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setGroupSummary(boolean)>
pub fn NotificationCompat_Builder::set_group_summary(
  self : NotificationCompat_Builder,
  is_group_summary : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_group_summary.borrow_args(1)
  args.set_bool(0, is_group_summary)
  let value = m_notification_compat_builder__set_group_summary.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_group_summary.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setLargeIcon", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the large icon that is shown in the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_Builder::set_large_icon(
  self : NotificationCompat_Builder,
  icon : T?,
) -> NotificationCompat_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_builder__set_large_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_large_icon_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setLargeIcon", b"(Landroid/graphics/drawable/Icon;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the large icon that is shown in the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setLargeIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] NotificationCompat_Builder::set_large_icon_icon(
  self : NotificationCompat_Builder,
  icon : T?,
) -> NotificationCompat_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_icon().as_jobject()
  }
  let value = m_notification_compat_builder__set_large_icon_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_lights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setLights", b"(III)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the argb value that you would like the LED on the device to blink, as well as the rate.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setLights(int,%20int,%20int)>
pub fn NotificationCompat_Builder::set_lights(
  self : NotificationCompat_Builder,
  argb : Int32,
  on_ms : Int32,
  off_ms : Int32,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_lights.borrow_args(3)
  args.set_i32(0, argb)
  args.set_i32(1, on_ms)
  args.set_i32(2, off_ms)
  let value = m_notification_compat_builder__set_lights.invoke_obj(self.0, args)
  m_notification_compat_builder__set_lights.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_local_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setLocalOnly", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set whether or not this notification is only relevant to the current device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setLocalOnly(boolean)>
pub fn NotificationCompat_Builder::set_local_only(
  self : NotificationCompat_Builder,
  b : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_local_only.borrow_args(1)
  args.set_bool(0, b)
  let value = m_notification_compat_builder__set_local_only.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_local_only.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setLocusId", b"(Landroidx/core/content/LocusIdCompat;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the `LocusIdCompat` associated with this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setLocusId(androidx.core.content.LocusIdCompat)>
pub fn[T : @AndroidxCoreContent.IsLocusIdCompat] NotificationCompat_Builder::set_locus_id(
  self : NotificationCompat_Builder,
  locus_id : T?,
) -> NotificationCompat_Builder {
  let held0 = match locus_id {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locus_id_compat().as_jobject()
  }
  let value = m_notification_compat_builder__set_locus_id.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_notification_silent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setNotificationSilent", b"()Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Silences this instance of the notification, regardless of the sounds or vibrations set on the notification or notification channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setNotificationSilent()>
pub fn NotificationCompat_Builder::set_notification_silent(
  self : NotificationCompat_Builder,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_notification_silent.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setNumber", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the number of items this notification represents.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setNumber(int)>
pub fn NotificationCompat_Builder::set_number(
  self : NotificationCompat_Builder,
  number : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_number.invoke_obj_i32(
    self.0,
    number,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_ongoing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setOngoing", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set whether this is an ongoing notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setOngoing(boolean)>
pub fn NotificationCompat_Builder::set_ongoing(
  self : NotificationCompat_Builder,
  ongoing : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_ongoing.borrow_args(1)
  args.set_bool(0, ongoing)
  let value = m_notification_compat_builder__set_ongoing.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_ongoing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_only_alert_once : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setOnlyAlertOnce", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set this flag if you would only like the sound, vibrate and ticker to be played if the notification is not already showing.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setOnlyAlertOnce(boolean)>
pub fn NotificationCompat_Builder::set_only_alert_once(
  self : NotificationCompat_Builder,
  only_alert_once : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_only_alert_once.borrow_args(1)
  args.set_bool(0, only_alert_once)
  let value = m_notification_compat_builder__set_only_alert_once.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_only_alert_once.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setPriority", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the relative priority for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setPriority(int)>
pub fn NotificationCompat_Builder::set_priority(
  self : NotificationCompat_Builder,
  pri : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_priority.invoke_obj_i32(
    self.0,
    pri,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setProgress", b"(IIZ)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the progress this notification represents, which may be represented as a `android.widget.ProgressBar`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setProgress(int,%20int,%20boolean)>
pub fn NotificationCompat_Builder::set_progress(
  self : NotificationCompat_Builder,
  max : Int32,
  progress : Int32,
  indeterminate : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_progress.borrow_args(3)
  args.set_i32(0, max)
  args.set_i32(1, progress)
  args.set_bool(2, indeterminate)
  let value = m_notification_compat_builder__set_progress.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_progress.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_public_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setPublicVersion", b"(Landroid/app/Notification;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Supply a replacement Notification whose contents should be shown in insecure contexts (i.e.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setPublicVersion(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_Builder::set_public_version(
  self : NotificationCompat_Builder,
  n : T?,
) -> NotificationCompat_Builder {
  let held0 = match n {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_notification().as_jobject()
  }
  let value = m_notification_compat_builder__set_public_version.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_remote_input_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setRemoteInputHistory", b"([Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the remote input history.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setRemoteInputHistory(java.lang.CharSequence[])>
pub fn NotificationCompat_Builder::set_remote_input_history(
  self : NotificationCompat_Builder,
  text : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> NotificationCompat_Builder {
  let held0 = match text {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_notification_compat_builder__set_remote_input_history.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_request_promoted_ongoing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setRequestPromotedOngoing",
  b"(Z)Landroidx/core/app/NotificationCompat$Builder;", false,
)

///|
/// Set whether this notification is requesting to be a promoted ongoing notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setRequestPromotedOngoing(boolean)>
pub fn NotificationCompat_Builder::set_request_promoted_ongoing(
  self : NotificationCompat_Builder,
  request_promoted_ongoing : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_request_promoted_ongoing.borrow_args(
    1,
  )
  args.set_bool(0, request_promoted_ongoing)
  let value = m_notification_compat_builder__set_request_promoted_ongoing.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_request_promoted_ongoing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_settings_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSettingsText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Provides text that will appear as a link to your application's settings.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSettingsText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_settings_text(
  self : NotificationCompat_Builder,
  text : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_settings_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_short_critical_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setShortCriticalText", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets a very short string summarizing the most critical information contained in the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setShortCriticalText(java.lang.String)>
pub fn NotificationCompat_Builder::set_short_critical_text(
  self : NotificationCompat_Builder,
  short_critical_text : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_short_critical_text.borrow_args(
    1,
  )
  args.set_string_opt(0, short_critical_text)
  let value = m_notification_compat_builder__set_short_critical_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__set_short_critical_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setShortcutId", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// From Android 11, messaging notifications (those that use `MessagingStyle`) that use this method to link to a published long-lived sharing shortcut may appear in a dedicated Conversation
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setShortcutId(java.lang.String)>
pub fn NotificationCompat_Builder::set_shortcut_id(
  self : NotificationCompat_Builder,
  shortcut_id : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_shortcut_id.borrow_args(1)
  args.set_string_opt(0, shortcut_id)
  let value = m_notification_compat_builder__set_shortcut_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__set_shortcut_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_shortcut_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setShortcutInfo", b"(Landroidx/core/content/pm/ShortcutInfoCompat;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Populates this notification with given `ShortcutInfoCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setShortcutInfo(androidx.core.content.pm.ShortcutInfoCompat)>
pub fn[T : @AndroidxCoreContentPm.IsShortcutInfoCompat] NotificationCompat_Builder::set_shortcut_info(
  self : NotificationCompat_Builder,
  shortcut_info : T?,
) -> NotificationCompat_Builder {
  let held0 = match shortcut_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_shortcut_info_compat().as_jobject()
  }
  let value = m_notification_compat_builder__set_shortcut_info.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_show_when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setShowWhen", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Control whether the timestamp set with `#setWhen(long) setWhen` is shown in the content view.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setShowWhen(boolean)>
pub fn NotificationCompat_Builder::set_show_when(
  self : NotificationCompat_Builder,
  show : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_show_when.borrow_args(1)
  args.set_bool(0, show)
  let value = m_notification_compat_builder__set_show_when.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_show_when.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_silent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSilent", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// If `true`, silences this instance of the notification and prevents the notification from peeking on screen, regardless of the importance, sounds, or vibrations set on the notification
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSilent(boolean)>
pub fn NotificationCompat_Builder::set_silent(
  self : NotificationCompat_Builder,
  silent : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_silent.borrow_args(1)
  args.set_bool(0, silent)
  let value = m_notification_compat_builder__set_silent.invoke_obj(self.0, args)
  m_notification_compat_builder__set_silent.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_small_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSmallIcon", b"(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the small icon to use in the notification layouts.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSmallIcon(androidx.core.graphics.drawable.IconCompat)>
pub fn[T : @AndroidxCoreGraphicsDrawable.IsIconCompat] NotificationCompat_Builder::set_small_icon(
  self : NotificationCompat_Builder,
  icon : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_small_icon.invoke_obj_obj(
    self.0,
    icon.as_icon_compat().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_small_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSmallIcon", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the small icon to use in the notification layouts.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSmallIcon(int)>
pub fn NotificationCompat_Builder::set_small_icon_int(
  self : NotificationCompat_Builder,
  icon : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_small_icon_int.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_small_icon_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSmallIcon", b"(II)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// A variant of `#setSmallIcon(int) setSmallIcon(int)` that takes an additional level parameter for when the icon is a `android.graphics.drawable.LevelListDrawable` LevelListDrawable}.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSmallIcon(int,%20int)>
pub fn NotificationCompat_Builder::set_small_icon_int_int(
  self : NotificationCompat_Builder,
  icon : Int32,
  level : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_small_icon_int_int.invoke_obj_i32_i32(
    self.0,
    icon,
    level,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_sort_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSortKey", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set a sort key that orders this notification among other notifications from the same package.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSortKey(java.lang.String)>
pub fn NotificationCompat_Builder::set_sort_key(
  self : NotificationCompat_Builder,
  sort_key : String?,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_sort_key.borrow_args(1)
  args.set_string_opt(0, sort_key)
  let value = m_notification_compat_builder__set_sort_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_builder__set_sort_key.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSound", b"(Landroid/net/Uri;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the sound to play.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSound(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] NotificationCompat_Builder::set_sound(
  self : NotificationCompat_Builder,
  sound : T?,
) -> NotificationCompat_Builder {
  let held0 = match sound {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  let value = m_notification_compat_builder__set_sound.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_sound_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSound", b"(Landroid/net/Uri;I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the sound to play.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSound(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] NotificationCompat_Builder::set_sound_int(
  self : NotificationCompat_Builder,
  sound : T?,
  stream_type : Int32,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_sound_int.borrow_args(2)
  let held0 = match sound {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, stream_type)
  let value = m_notification_compat_builder__set_sound_int.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_sound_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setStyle", b"(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Add a rich notification style to be applied at build time.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setStyle(androidx.core.app.NotificationCompat.Style)>
pub fn[T : IsNotificationCompat_Style] NotificationCompat_Builder::set_style(
  self : NotificationCompat_Builder,
  style : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_style.invoke_obj_obj(
    self.0,
    style.as_notification_compat_style().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_sub_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setSubText", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// This provides some additional information that is displayed in the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setSubText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_sub_text(
  self : NotificationCompat_Builder,
  text : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_sub_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_ticker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setTicker", b"(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the "ticker" text which is sent to accessibility services.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setTicker(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Builder::set_ticker(
  self : NotificationCompat_Builder,
  ticker_text : T,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_ticker.invoke_obj_obj(
    self.0,
    ticker_text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_ticker_remote_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setTicker", b"(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets the "ticker" text which is sent to accessibility services.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setTicker(java.lang.CharSequence,%20android.widget.RemoteViews)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidWidget.IsRemoteViews] NotificationCompat_Builder::set_ticker_remote_views(
  self : NotificationCompat_Builder,
  ticker_text : T0,
  views : T1?,
) -> NotificationCompat_Builder {
  let held1 = match views {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  let value = m_notification_compat_builder__set_ticker_remote_views.invoke_obj_obj_obj(
    self.0,
    ticker_text.to_char_sequence(),
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_timeout_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setTimeoutAfter", b"(J)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Specifies the time at which this notification should be canceled, if it is not already canceled.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setTimeoutAfter(long)>
pub fn NotificationCompat_Builder::set_timeout_after(
  self : NotificationCompat_Builder,
  duration_ms : Int64,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_timeout_after.invoke_obj_i64(
    self.0,
    duration_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_uses_chronometer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setUsesChronometer", b"(Z)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Show the `Notification#when` field as a stopwatch.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setUsesChronometer(boolean)>
pub fn NotificationCompat_Builder::set_uses_chronometer(
  self : NotificationCompat_Builder,
  b : Bool,
) -> NotificationCompat_Builder {
  let args = m_notification_compat_builder__set_uses_chronometer.borrow_args(1)
  args.set_bool(0, b)
  let value = m_notification_compat_builder__set_uses_chronometer.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_builder__set_uses_chronometer.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setVibrate", b"([J)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the vibration pattern to use.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setVibrate(long[])>
pub fn NotificationCompat_Builder::set_vibrate(
  self : NotificationCompat_Builder,
  pattern : @JniRuntime.JLongArray?,
) -> NotificationCompat_Builder {
  let held0 = match pattern {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_notification_compat_builder__set_vibrate.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setVisibility", b"(I)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Sets `Notification#visibility`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setVisibility(int)>
pub fn NotificationCompat_Builder::set_visibility(
  self : NotificationCompat_Builder,
  visibility : Int32,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_visibility.invoke_obj_i32(
    self.0,
    visibility,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__set_when : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"setWhen", b"(J)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Set the time that the event occurred.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#setWhen(long)>
pub fn NotificationCompat_Builder::set_when(
  self : NotificationCompat_Builder,
  when : Int64,
) -> NotificationCompat_Builder {
  let value = m_notification_compat_builder__set_when.invoke_obj_i64(
    self.0,
    when,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_compat_builder__when_if_showing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Builder", b"getWhenIfShowing", b"()J", false,
)

///|
/// return when if it is showing or 0 otherwise
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Builder#getWhenIfShowing()>
pub fn NotificationCompat_Builder::when_if_showing(
  self : NotificationCompat_Builder,
) -> Int64 {
  let value = m_notification_compat_builder__when_if_showing.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Builder::cast(
  obj : T,
) -> NotificationCompat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
