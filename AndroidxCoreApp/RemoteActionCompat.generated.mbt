///|
/// Represents a remote action that can be called from another process.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat>
/// java: androidx.core.app.RemoteActionCompat
pub struct RemoteActionCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompat with fn from_jobject(obj) {
  RemoteActionCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompat with fn static_class_name() {
  Some(b"androidx/core/app/RemoteActionCompat")
}

///|
pub impl Eq for RemoteActionCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteActionCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteActionCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteActionCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteActionCompat with Eq::{equal, not_equal}

///|
pub extend RemoteActionCompat with Hash::{hash_combine, hash}

///|
pub extend RemoteActionCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteActionCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteActionCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteActionCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteActionCompat {
  fn as_remote_action_compat(Self) -> RemoteActionCompat
}

///|
pub impl IsRemoteActionCompat for RemoteActionCompat with fn as_remote_action_compat(
  self,
) {
  self
}

///|
pub extend RemoteActionCompat with IsRemoteActionCompat::{
  as_remote_action_compat,
}

///|
pub impl @AndroidxVersionedparcelable.IsVersionedParcelable for RemoteActionCompat with fn as_versioned_parcelable(
  self,
) {
  @AndroidxVersionedparcelable.VersionedParcelable::from_jobject(self.0)
}

///|
pub extend RemoteActionCompat with @AndroidxVersionedparcelable.IsVersionedParcelable::{
  as_versioned_parcelable,
}

///|
pub impl @JavaLang.IsObject for RemoteActionCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteActionCompat with @JavaLang.IsObject::{as_object}

///|
let f_remote_action_compat__m_action_intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mActionIntent", b"Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mActionIntent>
pub fn RemoteActionCompat::get_m_action_intent(
  self : RemoteActionCompat,
) -> @AndroidApp.PendingIntent? {
  match f_remote_action_compat__m_action_intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
pub fn RemoteActionCompat::set_m_action_intent(
  self : RemoteActionCompat,
  value : @AndroidApp.PendingIntent,
) -> Unit {
  f_remote_action_compat__m_action_intent.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_remote_action_compat__m_content_description : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mContentDescription", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mContentDescription>
pub fn RemoteActionCompat::get_m_content_description(
  self : RemoteActionCompat,
) -> @JavaLang.CharSequence? {
  match f_remote_action_compat__m_content_description.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn RemoteActionCompat::set_m_content_description(
  self : RemoteActionCompat,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_remote_action_compat__m_content_description.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_remote_action_compat__m_enabled : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mEnabled", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mEnabled>
pub fn RemoteActionCompat::get_m_enabled(self : RemoteActionCompat) -> Bool {
  f_remote_action_compat__m_enabled.get_bool(self.0)
}

///|
pub fn RemoteActionCompat::set_m_enabled(
  self : RemoteActionCompat,
  value : Bool,
) -> Unit {
  f_remote_action_compat__m_enabled.set_bool(self.0, value)
}

///|
let f_remote_action_compat__m_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mIcon", b"Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mIcon>
pub fn RemoteActionCompat::get_m_icon(
  self : RemoteActionCompat,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  match f_remote_action_compat__m_icon.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
pub fn RemoteActionCompat::set_m_icon(
  self : RemoteActionCompat,
  value : @AndroidxCoreGraphicsDrawable.IconCompat,
) -> Unit {
  f_remote_action_compat__m_icon.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_remote_action_compat__m_should_show_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mShouldShowIcon", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mShouldShowIcon>
pub fn RemoteActionCompat::get_m_should_show_icon(
  self : RemoteActionCompat,
) -> Bool {
  f_remote_action_compat__m_should_show_icon.get_bool(self.0)
}

///|
pub fn RemoteActionCompat::set_m_should_show_icon(
  self : RemoteActionCompat,
  value : Bool,
) -> Unit {
  f_remote_action_compat__m_should_show_icon.set_bool(self.0, value)
}

///|
let f_remote_action_compat__m_title : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/RemoteActionCompat", b"mTitle", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#mTitle>
pub fn RemoteActionCompat::get_m_title(
  self : RemoteActionCompat,
) -> @JavaLang.CharSequence? {
  match f_remote_action_compat__m_title.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn RemoteActionCompat::set_m_title(
  self : RemoteActionCompat,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_remote_action_compat__m_title.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_remote_action_compat__action_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"getActionIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Return the action intent.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#getActionIntent()>
pub fn RemoteActionCompat::action_intent(
  self : RemoteActionCompat,
) -> @AndroidApp.PendingIntent {
  let value = m_remote_action_compat__action_intent.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.PendingIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.PendingIntent::from_jobject(obj)
  }
}

///|
let m_remote_action_compat__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return a content description representing the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#getContentDescription()>
pub fn RemoteActionCompat::content_description(
  self : RemoteActionCompat,
) -> @JavaLang.CharSequence {
  let value = m_remote_action_compat__content_description.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_remote_action_compat__create_from_remote_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"createFromRemoteAction", b"(Landroid/app/RemoteAction;)Landroidx/core/app/RemoteActionCompat;",
  true,
)

///|
/// Creates an RemoteActionCompat from a RemoteAction.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#createFromRemoteAction(android.app.RemoteAction)>
pub fn[T : @AndroidApp.IsRemoteAction] RemoteActionCompat::create_from_remote_action(
  remote_action : T,
) -> RemoteActionCompat {
  let value = m_remote_action_compat__create_from_remote_action.invoke_static_obj_obj(
    remote_action.as_remote_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteActionCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteActionCompat::from_jobject(obj)
  }
}

///|
let m_remote_action_compat__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"getIcon", b"()Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Return an icon representing the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#getIcon()>
pub fn RemoteActionCompat::icon(
  self : RemoteActionCompat,
) -> @AndroidxCoreGraphicsDrawable.IconCompat {
  let value = m_remote_action_compat__icon.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj)
  }
}

///|
let m_remote_action_compat__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"isEnabled", b"()Z", false,
)

///|
/// Return whether this action is enabled.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#isEnabled()>
pub fn RemoteActionCompat::is_enabled(self : RemoteActionCompat) -> Bool {
  let value = m_remote_action_compat__is_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_remote_action_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"<init>", b"()V", false,
)

///|
/// Used for VersionedParcelable.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#RemoteActionCompat()>
pub fn RemoteActionCompat::new() -> RemoteActionCompat {
  let made = m_remote_action_compat__new.invoke_new_0()
  match made {
    Some(obj) => RemoteActionCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteActionCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_action_compat__new_icon_compat_char_sequence_char_sequence_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"<init>", b"(Landroidx/core/graphics/drawable/IconCompat;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#RemoteActionCompat(androidx.core.graphics.drawable.IconCompat,%20java.lang.CharSequence,%20java.lang.CharSequence,%20android.app.PendingIntent)>
pub fn[
  T0 : @AndroidxCoreGraphicsDrawable.IsIconCompat,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T3 : @AndroidApp.IsPendingIntent,
] RemoteActionCompat::new_icon_compat_char_sequence_char_sequence_pending_intent(
  icon : T0,
  title : T1,
  content_description : T2,
  intent : T3,
) -> RemoteActionCompat {
  let args = m_remote_action_compat__new_icon_compat_char_sequence_char_sequence_pending_intent.borrow_args(
    4,
  )
  let held0 = icon.as_icon_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = content_description.to_char_sequence()
  args.set_obj(2, held2)
  let held3 = intent.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  let made = m_remote_action_compat__new_icon_compat_char_sequence_char_sequence_pending_intent.invoke_new(
    args,
  )
  m_remote_action_compat__new_icon_compat_char_sequence_char_sequence_pending_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RemoteActionCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteActionCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_action_compat__new_remote_action_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"<init>", b"(Landroidx/core/app/RemoteActionCompat;)V",
  false,
)

///|
/// Constructs a `RemoteActionCompat` using data from `other`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#RemoteActionCompat(androidx.core.app.RemoteActionCompat)>
pub fn[T : IsRemoteActionCompat] RemoteActionCompat::new_remote_action_compat(
  other : T,
) -> RemoteActionCompat {
  let made = m_remote_action_compat__new_remote_action_compat.invoke_new_obj(
    other.as_remote_action_compat().as_jobject(),
  )
  match made {
    Some(obj) => RemoteActionCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteActionCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_action_compat__set_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"setEnabled", b"(Z)V", false,
)

///|
/// Sets whether this action is enabled.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#setEnabled(boolean)>
pub fn RemoteActionCompat::set_enabled(
  self : RemoteActionCompat,
  enabled : Bool,
) -> Unit {
  m_remote_action_compat__set_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_remote_action_compat__set_should_show_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"setShouldShowIcon", b"(Z)V", false,
)

///|
/// Sets whether the icon should be shown.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#setShouldShowIcon(boolean)>
pub fn RemoteActionCompat::set_should_show_icon(
  self : RemoteActionCompat,
  should_show_icon : Bool,
) -> Unit {
  m_remote_action_compat__set_should_show_icon.invoke_void_bool(
    self.0,
    should_show_icon,
  )
}

///|
let m_remote_action_compat__should_show_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"shouldShowIcon", b"()Z", false,
)

///|
/// Return whether the icon should be shown.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#shouldShowIcon()>
pub fn RemoteActionCompat::should_show_icon(self : RemoteActionCompat) -> Bool {
  let value = m_remote_action_compat__should_show_icon.invoke_bool_0(self.0)
  value
}

///|
let m_remote_action_compat__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return an title representing the action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#getTitle()>
pub fn RemoteActionCompat::title(
  self : RemoteActionCompat,
) -> @JavaLang.CharSequence {
  let value = m_remote_action_compat__title.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_remote_action_compat__to_remote_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompat", b"toRemoteAction", b"()Landroid/app/RemoteAction;",
  false,
)

///|
/// Convert this compat object to `RemoteAction` object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompat#toRemoteAction()>
pub fn RemoteActionCompat::to_remote_action(
  self : RemoteActionCompat,
) -> @AndroidApp.RemoteAction {
  let value = m_remote_action_compat__to_remote_action.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.RemoteAction::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.RemoteAction::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteActionCompat::cast(
  obj : T,
) -> RemoteActionCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
