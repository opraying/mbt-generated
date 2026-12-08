///|
/// An item in the list
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem>
/// java: android.app.LauncherActivity$ListItem
pub struct LauncherActivity_ListItem(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_ListItem with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_ListItem with fn from_jobject(
  obj,
) {
  LauncherActivity_ListItem(obj)
}

///|
pub impl @JniRuntime.JavaObject for LauncherActivity_ListItem with fn static_class_name() {
  Some(b"android/app/LauncherActivity$ListItem")
}

///|
pub impl Eq for LauncherActivity_ListItem with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LauncherActivity_ListItem with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LauncherActivity_ListItem with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LauncherActivity_ListItem with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LauncherActivity_ListItem with Eq::{equal, not_equal}

///|
pub extend LauncherActivity_ListItem with Hash::{hash_combine, hash}

///|
pub extend LauncherActivity_ListItem with Show::{output, to_string}

///|
pub impl @debug.Debug for LauncherActivity_ListItem with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LauncherActivity_ListItem",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LauncherActivity_ListItem with @debug.Debug::{to_repr}

///|
pub(open) trait IsLauncherActivity_ListItem {
  fn as_launcher_activity_list_item(Self) -> LauncherActivity_ListItem
}

///|
pub impl IsLauncherActivity_ListItem for LauncherActivity_ListItem with fn as_launcher_activity_list_item(
  self,
) {
  self
}

///|
pub extend LauncherActivity_ListItem with IsLauncherActivity_ListItem::{
  as_launcher_activity_list_item,
}

///|
pub impl @JavaLang.IsObject for LauncherActivity_ListItem with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LauncherActivity_ListItem with @JavaLang.IsObject::{as_object}

///|
let f_launcher_activity_list_item__class_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"className", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#className>
pub fn LauncherActivity_ListItem::get_class_name(
  self : LauncherActivity_ListItem,
) -> String? {
  match f_launcher_activity_list_item__class_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn LauncherActivity_ListItem::set_class_name(
  self : LauncherActivity_ListItem,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_launcher_activity_list_item__class_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_launcher_activity_list_item__extras : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"extras", b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#extras>
pub fn LauncherActivity_ListItem::get_extras(
  self : LauncherActivity_ListItem,
) -> @AndroidOs.Bundle? {
  match f_launcher_activity_list_item__extras.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn LauncherActivity_ListItem::set_extras(
  self : LauncherActivity_ListItem,
  value : @AndroidOs.Bundle,
) -> Unit {
  f_launcher_activity_list_item__extras.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_launcher_activity_list_item__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"icon", b"Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#icon>
pub fn LauncherActivity_ListItem::get_icon(
  self : LauncherActivity_ListItem,
) -> @AndroidGraphicsDrawable.Drawable? {
  match f_launcher_activity_list_item__icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn LauncherActivity_ListItem::set_icon(
  self : LauncherActivity_ListItem,
  value : @AndroidGraphicsDrawable.Drawable,
) -> Unit {
  f_launcher_activity_list_item__icon.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_launcher_activity_list_item__label : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"label", b"Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#label>
pub fn LauncherActivity_ListItem::get_label(
  self : LauncherActivity_ListItem,
) -> @JavaLang.CharSequence? {
  match f_launcher_activity_list_item__label.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn LauncherActivity_ListItem::set_label(
  self : LauncherActivity_ListItem,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_launcher_activity_list_item__label.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_launcher_activity_list_item__package_name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"packageName", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#packageName>
pub fn LauncherActivity_ListItem::get_package_name(
  self : LauncherActivity_ListItem,
) -> String? {
  match f_launcher_activity_list_item__package_name.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn LauncherActivity_ListItem::set_package_name(
  self : LauncherActivity_ListItem,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_launcher_activity_list_item__package_name.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_launcher_activity_list_item__resolve_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LauncherActivity$ListItem", b"resolveInfo", b"Landroid/content/pm/ResolveInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#resolveInfo>
pub fn LauncherActivity_ListItem::get_resolve_info(
  self : LauncherActivity_ListItem,
) -> @AndroidContentPm.ResolveInfo? {
  match f_launcher_activity_list_item__resolve_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContentPm.ResolveInfo::from_jobject(obj))
  }
}

///|
pub fn LauncherActivity_ListItem::set_resolve_info(
  self : LauncherActivity_ListItem,
  value : @AndroidContentPm.ResolveInfo,
) -> Unit {
  f_launcher_activity_list_item__resolve_info.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_launcher_activity_list_item__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LauncherActivity$ListItem", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/LauncherActivity.ListItem#ListItem()>
pub fn LauncherActivity_ListItem::new() -> LauncherActivity_ListItem {
  let made = m_launcher_activity_list_item__new.invoke_new_0()
  match made {
    Some(obj) => LauncherActivity_ListItem::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LauncherActivity_ListItem::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LauncherActivity_ListItem::cast(
  obj : T,
) -> LauncherActivity_ListItem? {
  @JniRuntime.cast(obj.as_jobject())
}
