///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames>
/// java: android.icu.text.LocaleDisplayNames
pub struct LocaleDisplayNames(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames with fn from_jobject(obj) {
  LocaleDisplayNames(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames with fn static_class_name() {
  Some(b"android/icu/text/LocaleDisplayNames")
}

///|
pub impl Eq for LocaleDisplayNames with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleDisplayNames with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleDisplayNames with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleDisplayNames with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleDisplayNames with Eq::{equal, not_equal}

///|
pub extend LocaleDisplayNames with Hash::{hash_combine, hash}

///|
pub extend LocaleDisplayNames with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleDisplayNames with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocaleDisplayNames",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleDisplayNames with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleDisplayNames {
  fn as_locale_display_names(Self) -> LocaleDisplayNames
}

///|
pub impl IsLocaleDisplayNames for LocaleDisplayNames with fn as_locale_display_names(
  self,
) {
  self
}

///|
pub extend LocaleDisplayNames with IsLocaleDisplayNames::{
  as_locale_display_names,
}

///|
pub impl @JavaLang.IsObject for LocaleDisplayNames with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames with @JavaLang.IsObject::{as_object}

///|
let m_locale_display_names__dialect_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getDialectHandling", b"()Landroid/icu/text/LocaleDisplayNames$DialectHandling;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getDialectHandling()>
pub fn LocaleDisplayNames::dialect_handling(
  self : LocaleDisplayNames,
) -> LocaleDisplayNames_DialectHandling? {
  let value = m_locale_display_names__dialect_handling.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames_DialectHandling::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getContext", b"(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] LocaleDisplayNames::get_context(
  self : LocaleDisplayNames,
  arg0 : T,
) -> DisplayContext? {
  let value = m_locale_display_names__get_context.invoke_obj_obj(
    self.0,
    arg0.as_display_context_type().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/LocaleDisplayNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] LocaleDisplayNames::get_instance(
  locale : T,
) -> LocaleDisplayNames? {
  let value = m_locale_display_names__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_instance_array_display_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getInstance", b"(Landroid/icu/util/ULocale;[Landroid/icu/text/DisplayContext;)Landroid/icu/text/LocaleDisplayNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getInstance(android.icu.util.ULocale,%20android.icu.text.DisplayContext[])>
pub fn[T : @AndroidIcuUtil.IsULocale] LocaleDisplayNames::get_instance_array_display_context(
  locale : T,
  contexts : @JniRuntime.JObjectArray[DisplayContext],
) -> LocaleDisplayNames? {
  let args = m_locale_display_names__get_instance_array_display_context.borrow_args(
    2,
  )
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = contexts.as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_display_names__get_instance_array_display_context.invoke_static_obj(
    args,
  )
  m_locale_display_names__get_instance_array_display_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_instance_dialect_handling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/LocaleDisplayNames$DialectHandling;)Landroid/icu/text/LocaleDisplayNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getInstance(android.icu.util.ULocale,%20android.icu.text.LocaleDisplayNames.DialectHandling)>
pub fn[
  T0 : @AndroidIcuUtil.IsULocale,
  T1 : IsLocaleDisplayNames_DialectHandling,
] LocaleDisplayNames::get_instance_dialect_handling(
  locale : T0,
  dialect_handling : T1,
) -> LocaleDisplayNames? {
  let args = m_locale_display_names__get_instance_dialect_handling.borrow_args(
    2,
  )
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = dialect_handling
    .as_locale_display_names_dialect_handling()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_display_names__get_instance_dialect_handling.invoke_static_obj(
    args,
  )
  m_locale_display_names__get_instance_dialect_handling.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/LocaleDisplayNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] LocaleDisplayNames::get_instance_locale(
  locale : T,
) -> LocaleDisplayNames? {
  let value = m_locale_display_names__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_instance_locale_array_display_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getInstance", b"(Ljava/util/Locale;[Landroid/icu/text/DisplayContext;)Landroid/icu/text/LocaleDisplayNames;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getInstance(java.util.Locale,%20android.icu.text.DisplayContext[])>
pub fn[T : @JavaUtil.IsLocale] LocaleDisplayNames::get_instance_locale_array_display_context(
  locale : T,
  contexts : @JniRuntime.JObjectArray[DisplayContext],
) -> LocaleDisplayNames? {
  let args = m_locale_display_names__get_instance_locale_array_display_context.borrow_args(
    2,
  )
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = contexts.as_jobject()
  args.set_obj(1, held1)
  let value = m_locale_display_names__get_instance_locale_array_display_context.invoke_static_obj(
    args,
  )
  m_locale_display_names__get_instance_locale_array_display_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_ui_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getUiList", b"(Ljava/util/Set;ZLjava/util/Comparator;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/util/Set<Landroid/icu/util/ULocale;>;ZLjava/util/Comparator<Ljava/lang/Object;>;)Ljava/util/List<Landroid/icu/text/LocaleDisplayNames$UiListItem;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getUiList(java.util.Set,%20boolean,%20java.util.Comparator)>
pub fn[T0 : @JavaUtil.IsSet, T2 : @JavaUtil.IsComparator] LocaleDisplayNames::get_ui_list(
  self : LocaleDisplayNames,
  locale_set : T0,
  in_self : Bool,
  collator : T2,
) -> @JavaUtil.List[LocaleDisplayNames_UiListItem]? {
  let args = m_locale_display_names__get_ui_list.borrow_args(3)
  let held0 = locale_set.as_set().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, in_self)
  let held2 = collator.as_comparator().as_jobject()
  args.set_obj(2, held2)
  let value = m_locale_display_names__get_ui_list.invoke_obj(self.0, args)
  m_locale_display_names__get_ui_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_locale_display_names__get_ui_list_compare_whole_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getUiListCompareWholeItems", b"(Ljava/util/Set;Ljava/util/Comparator;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/util/Set<Landroid/icu/util/ULocale;>;Ljava/util/Comparator<Landroid/icu/text/LocaleDisplayNames$UiListItem;>;)Ljava/util/List<Landroid/icu/text/LocaleDisplayNames$UiListItem;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getUiListCompareWholeItems(java.util.Set,%20java.util.Comparator)>
pub fn[T0 : @JavaUtil.IsSet, T1 : @JavaUtil.IsComparator] LocaleDisplayNames::get_ui_list_compare_whole_items(
  self : LocaleDisplayNames,
  arg0 : T0,
  arg1 : T1,
) -> @JavaUtil.List[LocaleDisplayNames_UiListItem]? {
  let value = m_locale_display_names__get_ui_list_compare_whole_items.invoke_obj_obj_obj(
    self.0,
    arg0.as_set().as_jobject(),
    arg1.as_comparator().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_locale_display_names__key_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"keyDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#keyDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::key_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__key_display_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__key_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__key_display_name.release_args()
  value
}

///|
let m_locale_display_names__key_value_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"keyValueDisplayName", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#keyValueDisplayName(java.lang.String,%20java.lang.String)>
pub fn LocaleDisplayNames::key_value_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
  arg1 : String,
) -> String? {
  let args = m_locale_display_names__key_value_display_name.borrow_args(2)
  args.set_string(0, arg0)
  args.set_string(1, arg1)
  let value = m_locale_display_names__key_value_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__key_value_display_name.release_args()
  value
}

///|
let m_locale_display_names__language_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"languageDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#languageDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::language_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__language_display_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__language_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__language_display_name.release_args()
  value
}

///|
let m_locale_display_names__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"getLocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#getLocale()>
pub fn LocaleDisplayNames::locale(
  self : LocaleDisplayNames,
) -> @AndroidIcuUtil.ULocale? {
  let value = m_locale_display_names__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_locale_display_names__locale_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"localeDisplayName", b"(Landroid/icu/util/ULocale;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#localeDisplayName(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] LocaleDisplayNames::locale_display_name(
  self : LocaleDisplayNames,
  arg0 : T,
) -> String? {
  let value = m_locale_display_names__locale_display_name.invoke_string_obj(
    self.0,
    arg0.as_u_locale().as_jobject(),
  )
  value
}

///|
let m_locale_display_names__locale_display_name_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"localeDisplayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#localeDisplayName(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] LocaleDisplayNames::locale_display_name_locale(
  self : LocaleDisplayNames,
  arg0 : T,
) -> String? {
  let value = m_locale_display_names__locale_display_name_locale.invoke_string_obj(
    self.0,
    arg0.as_locale().as_jobject(),
  )
  value
}

///|
let m_locale_display_names__locale_display_name_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"localeDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#localeDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::locale_display_name_string(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__locale_display_name_string.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__locale_display_name_string.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__locale_display_name_string.release_args()
  value
}

///|
let m_locale_display_names__region_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"regionDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#regionDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::region_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__region_display_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__region_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__region_display_name.release_args()
  value
}

///|
let m_locale_display_names__script_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"scriptDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#scriptDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::script_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__script_display_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__script_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__script_display_name.release_args()
  value
}

///|
let m_locale_display_names__script_display_name_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"scriptDisplayName", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#scriptDisplayName(int)>
pub fn LocaleDisplayNames::script_display_name_int(
  self : LocaleDisplayNames,
  arg0 : Int32,
) -> String? {
  let value = m_locale_display_names__script_display_name_int.invoke_string_i32(
    self.0,
    arg0,
  )
  value
}

///|
let m_locale_display_names__variant_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames", b"variantDisplayName", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames#variantDisplayName(java.lang.String)>
pub fn LocaleDisplayNames::variant_display_name(
  self : LocaleDisplayNames,
  arg0 : String,
) -> String? {
  let args = m_locale_display_names__variant_display_name.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_locale_display_names__variant_display_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_locale_display_names__variant_display_name.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleDisplayNames::cast(
  obj : T,
) -> LocaleDisplayNames? {
  @JniRuntime.cast(obj.as_jobject())
}
