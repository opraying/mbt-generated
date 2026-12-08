///|
/// Helper for accessing features in `Intent`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat>
/// java: androidx.core.content.IntentCompat
pub struct IntentCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentCompat with fn from_jobject(obj) {
  IntentCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentCompat with fn static_class_name() {
  Some(b"androidx/core/content/IntentCompat")
}

///|
pub impl Eq for IntentCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentCompat with Eq::{equal, not_equal}

///|
pub extend IntentCompat with Hash::{hash_combine, hash}

///|
pub extend IntentCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentCompat with fn to_repr(self) {
  @debug.Repr::opaque_("IntentCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IntentCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentCompat {
  fn as_intent_compat(Self) -> IntentCompat
}

///|
pub impl IsIntentCompat for IntentCompat with fn as_intent_compat(self) {
  self
}

///|
pub extend IntentCompat with IsIntentCompat::{as_intent_compat}

///|
pub impl @JavaLang.IsObject for IntentCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#ACTION_CREATE_REMINDER>
pub const IntentCompat_ACTION_CREATE_REMINDER : String = "android.intent.action.CREATE_REMINDER"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#CATEGORY_LEANBACK_LAUNCHER>
pub const IntentCompat_CATEGORY_LEANBACK_LAUNCHER : String = "android.intent.category.LEANBACK_LAUNCHER"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#EXTRA_HTML_TEXT>
pub const IntentCompat_EXTRA_HTML_TEXT : String = "android.intent.extra.HTML_TEXT"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#EXTRA_START_PLAYBACK>
pub const IntentCompat_EXTRA_START_PLAYBACK : String = "android.intent.extra.START_PLAYBACK"

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#EXTRA_TIME>
pub const IntentCompat_EXTRA_TIME : String = "android.intent.extra.TIME"

///|
let m_intent_compat__create_manage_unused_app_restrictions_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"createManageUnusedAppRestrictionsIntent",
  b"(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;", true,
)

///|
/// Make an Intent to redirect the user to UI to manage their unused app restriction settings for a particular app (e.g.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#createManageUnusedAppRestrictionsIntent(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] IntentCompat::create_manage_unused_app_restrictions_intent(
  context : T,
  package_name : String,
) -> @AndroidContent.Intent {
  let args = m_intent_compat__create_manage_unused_app_restrictions_intent.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let value = m_intent_compat__create_manage_unused_app_restrictions_intent.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_intent_compat__create_manage_unused_app_restrictions_intent.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_intent_compat__get_parcelable_array_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"getParcelableArrayExtra", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)[Landroid/os/Parcelable;",
  true,
)

///|
/// Retrieve extended data from the intent.
/// signature: (Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class<+Landroid/os/Parcelable;>;)[Landroid/os/Parcelable;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#getParcelableArrayExtra(android.content.Intent,%20java.lang.String,%20java.lang.Class)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @JavaLang.IsClass] IntentCompat::get_parcelable_array_extra(
  in_ : T0,
  name : String?,
  clazz : T2,
) -> @JniRuntime.JObjectArray[@AndroidOs.Parcelable]? {
  let args = m_intent_compat__get_parcelable_array_extra.borrow_args(3)
  let held0 = in_.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_compat__get_parcelable_array_extra.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_intent_compat__get_parcelable_array_extra.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_intent_compat__get_parcelable_array_list_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"getParcelableArrayListExtra", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;",
  true,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class<+TT;>;)Ljava/util/ArrayList<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#getParcelableArrayListExtra(android.content.Intent,%20java.lang.String,%20java.lang.Class)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @JavaLang.IsClass] IntentCompat::get_parcelable_array_list_extra(
  in_ : T0,
  name : String?,
  clazz : T2,
) -> @JavaUtil.ArrayList[@JniRuntime.JObject]? {
  let args = m_intent_compat__get_parcelable_array_list_extra.borrow_args(3)
  let held0 = in_.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  let held2 = clazz.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_compat__get_parcelable_array_list_extra.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_intent_compat__get_parcelable_array_list_extra.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.ArrayList::from_jobject(obj))
  }
}

///|
let m_intent_compat__get_parcelable_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"getParcelableExtra", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;",
  true,
)

///|
/// Retrieve extended data from the intent.
/// signature: <T:Ljava/lang/Object;>(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#getParcelableExtra(android.content.Intent,%20java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidContent.IsIntent] IntentCompat::get_parcelable_extra(
  in_ : W,
  name : String?,
  clazz : @JavaLang.Class[T],
) -> T? {
  let args = m_intent_compat__get_parcelable_extra.borrow_args(3)
  let held0 = in_.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, name)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_compat__get_parcelable_extra.invoke_static_obj(args)
  args.drop_locals()
  m_intent_compat__get_parcelable_extra.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_intent_compat__get_serializable_extra : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"getSerializableExtra", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;",
  true,
)

///|
/// Returns the value associated with the given key or `null` if: No mapping of the desired type exists for the given key.
/// signature: <T::Ljava/io/Serializable;>(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#getSerializableExtra(android.content.Intent,%20java.lang.String,%20java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidContent.IsIntent] IntentCompat::get_serializable_extra(
  in_ : W,
  key : String?,
  clazz : @JavaLang.Class[T],
) -> T? {
  let args = m_intent_compat__get_serializable_extra.borrow_args(3)
  let held0 = in_.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, key)
  let held2 = clazz.as_jobject()
  args.set_obj(2, held2)
  let value = m_intent_compat__get_serializable_extra.invoke_static_obj(args)
  args.drop_locals()
  m_intent_compat__get_serializable_extra.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
let m_intent_compat__make_main_selector_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/IntentCompat", b"makeMainSelectorActivity", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;",
  true,
)

///|
/// Make an Intent for the main activity of an application, without specifying a specific activity to run but giving a selector to find the activity.
/// Docs: <https://developer.android.com/reference/androidx/core/content/IntentCompat#makeMainSelectorActivity(java.lang.String,%20java.lang.String)>
pub fn IntentCompat::make_main_selector_activity(
  selector_action : String,
  selector_category : String,
) -> @AndroidContent.Intent {
  let args = m_intent_compat__make_main_selector_activity.borrow_args(2)
  args.set_string(0, selector_action)
  args.set_string(1, selector_category)
  let value = m_intent_compat__make_main_selector_activity.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_intent_compat__make_main_selector_activity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentCompat::cast(obj : T) -> IntentCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
