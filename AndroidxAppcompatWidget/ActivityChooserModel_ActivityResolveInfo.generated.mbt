///|
/// Represents an activity.
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Landroidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo;>;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo>
/// java: androidx.appcompat.widget.ActivityChooserModel$ActivityResolveInfo
pub struct ActivityChooserModel_ActivityResolveInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityResolveInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityResolveInfo with fn from_jobject(
  obj,
) {
  ActivityChooserModel_ActivityResolveInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityChooserModel_ActivityResolveInfo with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo")
}

///|
pub impl Eq for ActivityChooserModel_ActivityResolveInfo with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityChooserModel_ActivityResolveInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityChooserModel_ActivityResolveInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with Eq::{equal, not_equal}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityChooserModel_ActivityResolveInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityChooserModel_ActivityResolveInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityChooserModel_ActivityResolveInfo {
  fn as_activity_chooser_model_activity_resolve_info(Self) -> ActivityChooserModel_ActivityResolveInfo
}

///|
pub impl IsActivityChooserModel_ActivityResolveInfo for ActivityChooserModel_ActivityResolveInfo with fn as_activity_chooser_model_activity_resolve_info(
  self,
) {
  self
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with IsActivityChooserModel_ActivityResolveInfo::{
  as_activity_chooser_model_activity_resolve_info,
}

///|
pub impl @JavaLang.IsComparable for ActivityChooserModel_ActivityResolveInfo with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsObject for ActivityChooserModel_ActivityResolveInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityChooserModel_ActivityResolveInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let f_activity_chooser_model_activity_resolve_info__resolve_info : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"resolveInfo",
  b"Landroid/content/pm/ResolveInfo;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#resolveInfo>
pub fn ActivityChooserModel_ActivityResolveInfo::get_resolve_info(
  self : ActivityChooserModel_ActivityResolveInfo,
) -> @AndroidContentPm.ResolveInfo? {
  match
    f_activity_chooser_model_activity_resolve_info__resolve_info.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContentPm.ResolveInfo::from_jobject(obj))
  }
}

///|
let f_activity_chooser_model_activity_resolve_info__weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"weight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#weight>
pub fn ActivityChooserModel_ActivityResolveInfo::get_weight(
  self : ActivityChooserModel_ActivityResolveInfo,
) -> Float {
  f_activity_chooser_model_activity_resolve_info__weight.get_f32(self.0)
}

///|
pub fn ActivityChooserModel_ActivityResolveInfo::set_weight(
  self : ActivityChooserModel_ActivityResolveInfo,
  value : Float,
) -> Unit {
  f_activity_chooser_model_activity_resolve_info__weight.set_f32(self.0, value)
}

///|
let m_activity_chooser_model_activity_resolve_info__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"compareTo",
  b"(Landroidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#compareTo(androidx.appcompat.widget.ActivityChooserModel.ActivityResolveInfo)>
pub fn[T : IsActivityChooserModel_ActivityResolveInfo] ActivityChooserModel_ActivityResolveInfo::compare_to(
  self : ActivityChooserModel_ActivityResolveInfo,
  another : T,
) -> Int32 {
  let value = m_activity_chooser_model_activity_resolve_info__compare_to.invoke_i32_obj(
    self.0,
    another.as_activity_chooser_model_activity_resolve_info().as_jobject(),
  )
  value
}

///|
let m_activity_chooser_model_activity_resolve_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"equals",
  b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ActivityChooserModel_ActivityResolveInfo::equals(
  self : ActivityChooserModel_ActivityResolveInfo,
  obj : T,
) -> Bool {
  let value = m_activity_chooser_model_activity_resolve_info__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_activity_chooser_model_activity_resolve_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"hashCode",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#hashCode()>
pub fn ActivityChooserModel_ActivityResolveInfo::hash_code(
  self : ActivityChooserModel_ActivityResolveInfo,
) -> Int32 {
  let value = m_activity_chooser_model_activity_resolve_info__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_activity_chooser_model_activity_resolve_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"<init>",
  b"(Landroid/content/pm/ResolveInfo;)V", false,
)

///|
/// Creates a new instance.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#ActivityResolveInfo(android.content.pm.ResolveInfo)>
pub fn[T : @AndroidContentPm.IsResolveInfo] ActivityChooserModel_ActivityResolveInfo::new(
  resolve_info : T,
) -> ActivityChooserModel_ActivityResolveInfo {
  let made = m_activity_chooser_model_activity_resolve_info__new.invoke_new_obj(
    resolve_info.as_resolve_info().as_jobject(),
  )
  match made {
    Some(obj) => ActivityChooserModel_ActivityResolveInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityChooserModel_ActivityResolveInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_chooser_model_activity_resolve_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActivityChooserModel$ActivityResolveInfo", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActivityChooserModel.ActivityResolveInfo#toString()>
pub fn ActivityChooserModel_ActivityResolveInfo::to_string_(
  self : ActivityChooserModel_ActivityResolveInfo,
) -> String? {
  let value = m_activity_chooser_model_activity_resolve_info__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityChooserModel_ActivityResolveInfo::cast(
  obj : T,
) -> ActivityChooserModel_ActivityResolveInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
