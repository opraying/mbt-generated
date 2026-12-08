///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem>
/// java: android.icu.text.LocaleDisplayNames$UiListItem
pub struct LocaleDisplayNames_UiListItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_UiListItem with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_UiListItem with fn from_jobject(
  obj,
) {
  LocaleDisplayNames_UiListItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_UiListItem with fn static_class_name() {
  Some(b"android/icu/text/LocaleDisplayNames$UiListItem")
}

///|
pub impl Eq for LocaleDisplayNames_UiListItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleDisplayNames_UiListItem with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleDisplayNames_UiListItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleDisplayNames_UiListItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleDisplayNames_UiListItem with Eq::{equal, not_equal}

///|
pub extend LocaleDisplayNames_UiListItem with Hash::{hash_combine, hash}

///|
pub extend LocaleDisplayNames_UiListItem with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleDisplayNames_UiListItem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocaleDisplayNames_UiListItem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleDisplayNames_UiListItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleDisplayNames_UiListItem {
  fn as_locale_display_names_ui_list_item(Self) -> LocaleDisplayNames_UiListItem
}

///|
pub impl IsLocaleDisplayNames_UiListItem for LocaleDisplayNames_UiListItem with fn as_locale_display_names_ui_list_item(
  self,
) {
  self
}

///|
pub extend LocaleDisplayNames_UiListItem with IsLocaleDisplayNames_UiListItem::{
  as_locale_display_names_ui_list_item,
}

///|
pub impl @JavaLang.IsObject for LocaleDisplayNames_UiListItem with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames_UiListItem with @JavaLang.IsObject::{as_object}

///|
let f_locale_display_names_ui_list_item__minimized : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"minimized", b"Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#minimized>
pub fn LocaleDisplayNames_UiListItem::get_minimized(
  self : LocaleDisplayNames_UiListItem,
) -> @AndroidIcuUtil.ULocale? {
  match f_locale_display_names_ui_list_item__minimized.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let f_locale_display_names_ui_list_item__modified : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"modified", b"Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#modified>
pub fn LocaleDisplayNames_UiListItem::get_modified(
  self : LocaleDisplayNames_UiListItem,
) -> @AndroidIcuUtil.ULocale? {
  match f_locale_display_names_ui_list_item__modified.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let f_locale_display_names_ui_list_item__name_in_display_locale : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"nameInDisplayLocale", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#nameInDisplayLocale>
pub fn LocaleDisplayNames_UiListItem::get_name_in_display_locale(
  self : LocaleDisplayNames_UiListItem,
) -> String? {
  match
    f_locale_display_names_ui_list_item__name_in_display_locale.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_locale_display_names_ui_list_item__name_in_self : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"nameInSelf", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#nameInSelf>
pub fn LocaleDisplayNames_UiListItem::get_name_in_self(
  self : LocaleDisplayNames_UiListItem,
) -> String? {
  match f_locale_display_names_ui_list_item__name_in_self.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let m_locale_display_names_ui_list_item__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocaleDisplayNames_UiListItem::equals(
  self : LocaleDisplayNames_UiListItem,
  obj : T,
) -> Bool {
  let value = m_locale_display_names_ui_list_item__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_locale_display_names_ui_list_item__get_comparator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"getComparator", b"(Ljava/util/Comparator;Z)Ljava/util/Comparator;",
  true,
)

///|
/// signature: (Ljava/util/Comparator<Ljava/lang/Object;>;Z)Ljava/util/Comparator<Landroid/icu/text/LocaleDisplayNames$UiListItem;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#getComparator(java.util.Comparator,%20boolean)>
pub fn[T : @JavaUtil.IsComparator] LocaleDisplayNames_UiListItem::get_comparator(
  comparator : T,
  in_self : Bool,
) -> @JavaUtil.Comparator[LocaleDisplayNames_UiListItem]? {
  let args = m_locale_display_names_ui_list_item__get_comparator.borrow_args(2)
  let held0 = comparator.as_comparator().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, in_self)
  let value = m_locale_display_names_ui_list_item__get_comparator.invoke_static_obj(
    args,
  )
  m_locale_display_names_ui_list_item__get_comparator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Comparator::from_jobject(obj))
  }
}

///|
let m_locale_display_names_ui_list_item__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#hashCode()>
pub fn LocaleDisplayNames_UiListItem::hash_code(
  self : LocaleDisplayNames_UiListItem,
) -> Int32 {
  let value = m_locale_display_names_ui_list_item__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_locale_display_names_ui_list_item__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"<init>", b"(Landroid/icu/util/ULocale;Landroid/icu/util/ULocale;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#UiListItem(android.icu.util.ULocale,%20android.icu.util.ULocale,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : @AndroidIcuUtil.IsULocale] LocaleDisplayNames_UiListItem::new(
  minimized : T0,
  modified : T1,
  name_in_display_locale : String,
  name_in_self : String,
) -> LocaleDisplayNames_UiListItem {
  let args = m_locale_display_names_ui_list_item__new.borrow_args(4)
  let held0 = minimized.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = modified.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, name_in_display_locale)
  args.set_string(3, name_in_self)
  let made = m_locale_display_names_ui_list_item__new.invoke_new(args)
  args.drop_locals()
  m_locale_display_names_ui_list_item__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LocaleDisplayNames_UiListItem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleDisplayNames_UiListItem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_locale_display_names_ui_list_item__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$UiListItem", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.UiListItem#toString()>
pub fn LocaleDisplayNames_UiListItem::to_string_(
  self : LocaleDisplayNames_UiListItem,
) -> String? {
  let value = m_locale_display_names_ui_list_item__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleDisplayNames_UiListItem::cast(
  obj : T,
) -> LocaleDisplayNames_UiListItem? {
  @JniRuntime.cast(obj.as_jobject())
}
