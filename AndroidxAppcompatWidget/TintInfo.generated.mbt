///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo>
/// java: androidx.appcompat.widget.TintInfo
pub struct TintInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TintInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TintInfo with fn from_jobject(obj) {
  TintInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TintInfo with fn static_class_name() {
  Some(b"androidx/appcompat/widget/TintInfo")
}

///|
pub impl Eq for TintInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TintInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TintInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TintInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TintInfo with Eq::{equal, not_equal}

///|
pub extend TintInfo with Hash::{hash_combine, hash}

///|
pub extend TintInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TintInfo with fn to_repr(self) {
  @debug.Repr::opaque_("TintInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TintInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTintInfo {
  fn as_tint_info(Self) -> TintInfo
}

///|
pub impl IsTintInfo for TintInfo with fn as_tint_info(self) {
  self
}

///|
pub extend TintInfo with IsTintInfo::{as_tint_info}

///|
pub impl @JavaLang.IsObject for TintInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TintInfo with @JavaLang.IsObject::{as_object}

///|
let f_tint_info__m_has_tint_list : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/TintInfo", b"mHasTintList", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo#mHasTintList>
pub fn TintInfo::get_m_has_tint_list(self : TintInfo) -> Bool {
  f_tint_info__m_has_tint_list.get_bool(self.0)
}

///|
pub fn TintInfo::set_m_has_tint_list(self : TintInfo, value : Bool) -> Unit {
  f_tint_info__m_has_tint_list.set_bool(self.0, value)
}

///|
let f_tint_info__m_has_tint_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/TintInfo", b"mHasTintMode", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo#mHasTintMode>
pub fn TintInfo::get_m_has_tint_mode(self : TintInfo) -> Bool {
  f_tint_info__m_has_tint_mode.get_bool(self.0)
}

///|
pub fn TintInfo::set_m_has_tint_mode(self : TintInfo, value : Bool) -> Unit {
  f_tint_info__m_has_tint_mode.set_bool(self.0, value)
}

///|
let f_tint_info__m_tint_list : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/TintInfo", b"mTintList", b"Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo#mTintList>
pub fn TintInfo::get_m_tint_list(
  self : TintInfo,
) -> @AndroidContentRes.ColorStateList? {
  match f_tint_info__m_tint_list.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
pub fn TintInfo::set_m_tint_list(
  self : TintInfo,
  value : @AndroidContentRes.ColorStateList,
) -> Unit {
  f_tint_info__m_tint_list.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_tint_info__m_tint_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/TintInfo", b"mTintMode", b"Landroid/graphics/PorterDuff$Mode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo#mTintMode>
pub fn TintInfo::get_m_tint_mode(
  self : TintInfo,
) -> @AndroidGraphics.PorterDuff_Mode? {
  match f_tint_info__m_tint_mode.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
pub fn TintInfo::set_m_tint_mode(
  self : TintInfo,
  value : @AndroidGraphics.PorterDuff_Mode,
) -> Unit {
  f_tint_info__m_tint_mode.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_tint_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/TintInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/TintInfo#TintInfo()>
pub fn TintInfo::new() -> TintInfo {
  let made = m_tint_info__new.invoke_new_0()
  match made {
    Some(obj) => TintInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TintInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TintInfo::cast(obj : T) -> TintInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
