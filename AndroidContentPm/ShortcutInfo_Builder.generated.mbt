///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder>
/// java: android.content.pm.ShortcutInfo$Builder
pub struct ShortcutInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo_Builder with fn from_jobject(
  obj,
) {
  ShortcutInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortcutInfo_Builder with fn static_class_name() {
  Some(b"android/content/pm/ShortcutInfo$Builder")
}

///|
pub impl Eq for ShortcutInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortcutInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortcutInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortcutInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortcutInfo_Builder with Eq::{equal, not_equal}

///|
pub extend ShortcutInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend ShortcutInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortcutInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShortcutInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortcutInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortcutInfo_Builder {
  fn as_shortcut_info_builder(Self) -> ShortcutInfo_Builder
}

///|
pub impl IsShortcutInfo_Builder for ShortcutInfo_Builder with fn as_shortcut_info_builder(
  self,
) {
  self
}

///|
pub extend ShortcutInfo_Builder with IsShortcutInfo_Builder::{
  as_shortcut_info_builder,
}

///|
pub impl @JavaLang.IsObject for ShortcutInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortcutInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_shortcut_info_builder__add_capability_binding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"addCapabilityBinding", b"(Landroid/content/pm/Capability;Landroid/content/pm/CapabilityParams;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#addCapabilityBinding(android.content.pm.Capability,%20android.content.pm.CapabilityParams)>
pub fn[T0 : IsCapability, T1 : IsCapabilityParams] ShortcutInfo_Builder::add_capability_binding(
  self : ShortcutInfo_Builder,
  capability : T0,
  capability_params : T1?,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held1 = match capability_params {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_capability_params().as_jobject()
  }
  let value = m_shortcut_info_builder__add_capability_binding.invoke_obj_obj_obj(
    self.0,
    capability.as_capability().as_jobject(),
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::add_capability_binding_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"build", b"()Landroid/content/pm/ShortcutInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#build()>
pub fn ShortcutInfo_Builder::build(self : ShortcutInfo_Builder) -> ShortcutInfo {
  let value = m_shortcut_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#Builder(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] ShortcutInfo_Builder::new(
  context : T,
  id : String,
) -> ShortcutInfo_Builder {
  let args = m_shortcut_info_builder__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, id)
  let made = m_shortcut_info_builder__new.invoke_new(args)
  args.drop_locals()
  m_shortcut_info_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_shortcut_info_builder__set_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setActivity", b"(Landroid/content/ComponentName;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setActivity(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] ShortcutInfo_Builder::set_activity(
  self : ShortcutInfo_Builder,
  activity : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_activity.invoke_obj_obj(
    self.0,
    activity.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setCategories", b"(Ljava/util/Set;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)Landroid/content/pm/ShortcutInfo$Builder;
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setCategories(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] ShortcutInfo_Builder::set_categories(
  self : ShortcutInfo_Builder,
  categories : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_categories.invoke_obj_obj(
    self.0,
    categories.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_disabled_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setDisabledMessage", b"(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setDisabledMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ShortcutInfo_Builder::set_disabled_message(
  self : ShortcutInfo_Builder,
  disabled_message : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_disabled_message.invoke_obj_obj(
    self.0,
    disabled_message.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_excluded_from_surfaces : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setExcludedFromSurfaces", b"(I)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setExcludedFromSurfaces(int)>
pub fn ShortcutInfo_Builder::set_excluded_from_surfaces(
  self : ShortcutInfo_Builder,
  surfaces : Int32,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_shortcut_info_builder__set_excluded_from_surfaces.invoke_obj_i32(
    self.0,
    surfaces,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_excluded_from_surfaces_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_shortcut_info_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setExtras", b"(Landroid/os/PersistableBundle;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setExtras(android.os.PersistableBundle)>
pub fn[T : @AndroidOs.IsPersistableBundle] ShortcutInfo_Builder::set_extras(
  self : ShortcutInfo_Builder,
  extras : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_extras.invoke_obj_obj(
    self.0,
    extras.as_persistable_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setIcon", b"(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] ShortcutInfo_Builder::set_icon(
  self : ShortcutInfo_Builder,
  icon : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_icon.invoke_obj_obj(
    self.0,
    icon.as_icon().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setIntent", b"(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setIntent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] ShortcutInfo_Builder::set_intent(
  self : ShortcutInfo_Builder,
  intent : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_intent.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_intents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setIntents", b"([Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setIntents(android.content.Intent[])>
pub fn ShortcutInfo_Builder::set_intents(
  self : ShortcutInfo_Builder,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_intents.invoke_obj_obj(
    self.0,
    intents.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_locus_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setLocusId", b"(Landroid/content/LocusId;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setLocusId(android.content.LocusId)>
pub fn[T : @AndroidContent.IsLocusId] ShortcutInfo_Builder::set_locus_id(
  self : ShortcutInfo_Builder,
  locus_id : T,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_shortcut_info_builder__set_locus_id.invoke_obj_obj(
    self.0,
    locus_id.as_locus_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_locus_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shortcut_info_builder__set_long_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setLongLabel", b"(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setLongLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ShortcutInfo_Builder::set_long_label(
  self : ShortcutInfo_Builder,
  long_label : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_long_label.invoke_obj_obj(
    self.0,
    long_label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_long_lived : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setLongLived", b"(Z)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setLongLived(boolean)>
pub fn ShortcutInfo_Builder::set_long_lived(
  self : ShortcutInfo_Builder,
  long_lived : Bool,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_shortcut_info_builder__set_long_lived.borrow_args(1)
  args.set_bool(0, long_lived)
  let value = m_shortcut_info_builder__set_long_lived.invoke_obj(self.0, args)
  m_shortcut_info_builder__set_long_lived.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_long_lived_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shortcut_info_builder__set_person : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setPerson", b"(Landroid/app/Person;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setPerson(android.app.Person)>
pub fn ShortcutInfo_Builder::set_person(
  self : ShortcutInfo_Builder,
  person : @JniRuntime.JObject,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_shortcut_info_builder__set_person.invoke_obj_obj(
    self.0,
    person.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_person_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shortcut_info_builder__set_persons : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setPersons", b"([Landroid/app/Person;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setPersons(android.app.Person[])>
pub fn ShortcutInfo_Builder::set_persons(
  self : ShortcutInfo_Builder,
  persons : @JniRuntime.JObjectArray[@JniRuntime.JObject],
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_shortcut_info_builder__set_persons.invoke_obj_obj(
    self.0,
    persons.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_persons_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_shortcut_info_builder__set_rank : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setRank", b"(I)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setRank(int)>
pub fn ShortcutInfo_Builder::set_rank(
  self : ShortcutInfo_Builder,
  rank : Int32,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_rank.invoke_obj_i32(self.0, rank)
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_short_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setShortLabel", b"(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setShortLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ShortcutInfo_Builder::set_short_label(
  self : ShortcutInfo_Builder,
  short_label : T,
) -> ShortcutInfo_Builder {
  let value = m_shortcut_info_builder__set_short_label.invoke_obj_obj(
    self.0,
    short_label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
let m_shortcut_info_builder__set_starting_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ShortcutInfo$Builder", b"setStartingTheme", b"(I)Landroid/content/pm/ShortcutInfo$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/ShortcutInfo.Builder#setStartingTheme(int)>
pub fn ShortcutInfo_Builder::set_starting_theme(
  self : ShortcutInfo_Builder,
  theme_res_id : Int32,
) -> ShortcutInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_shortcut_info_builder__set_starting_theme.invoke_obj_i32(
    self.0,
    theme_res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ShortcutInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ShortcutInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn ShortcutInfo_Builder::set_starting_theme_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortcutInfo_Builder::cast(
  obj : T,
) -> ShortcutInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
