///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView>
/// java: android.hardware.biometrics.PromptVerticalListContentView
pub struct PromptVerticalListContentView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView with fn from_jobject(
  obj,
) {
  PromptVerticalListContentView(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptVerticalListContentView")
}

///|
pub impl Eq for PromptVerticalListContentView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptVerticalListContentView with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptVerticalListContentView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptVerticalListContentView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptVerticalListContentView with Eq::{equal, not_equal}

///|
pub extend PromptVerticalListContentView with Hash::{hash_combine, hash}

///|
pub extend PromptVerticalListContentView with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptVerticalListContentView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PromptVerticalListContentView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptVerticalListContentView with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptVerticalListContentView {
  fn as_prompt_vertical_list_content_view(Self) -> PromptVerticalListContentView
}

///|
pub impl IsPromptVerticalListContentView for PromptVerticalListContentView with fn as_prompt_vertical_list_content_view(
  self,
) {
  self
}

///|
pub extend PromptVerticalListContentView with IsPromptVerticalListContentView::{
  as_prompt_vertical_list_content_view,
}

///|
pub impl IsPromptContentView for PromptVerticalListContentView with fn as_prompt_content_view(
  self,
) {
  PromptContentView::from_jobject(self.0)
}

///|
pub extend PromptVerticalListContentView with IsPromptContentView::{
  as_prompt_content_view,
}

///|
pub impl @AndroidOs.IsParcelable for PromptVerticalListContentView with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PromptVerticalListContentView with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PromptVerticalListContentView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptVerticalListContentView with @JavaLang.IsObject::{as_object}

///|
let f_prompt_vertical_list_content_view__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/biometrics/PromptVerticalListContentView;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#CREATOR>
pub fn PromptVerticalListContentView::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_prompt_vertical_list_content_view__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#describeContents()>
pub fn PromptVerticalListContentView::describe_contents(
  self : PromptVerticalListContentView,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PromptVerticalListContentView::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"getDescription",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#getDescription()>
pub fn PromptVerticalListContentView::description(
  self : PromptVerticalListContentView,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view__description.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn PromptVerticalListContentView::description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__list_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"getListItems",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/hardware/biometrics/PromptContentItem;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#getListItems()>
pub fn PromptVerticalListContentView::list_items(
  self : PromptVerticalListContentView,
) -> @JavaUtil.List[PromptContentItem] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view__list_items.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView::list_items_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__max_each_item_character_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"getMaxEachItemCharacterNumber",
  b"()I", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#getMaxEachItemCharacterNumber()>
pub fn PromptVerticalListContentView::max_each_item_character_number() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view__max_each_item_character_number.invoke_static_i32_0()
  value
}

///|
pub fn PromptVerticalListContentView::max_each_item_character_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__max_item_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"getMaxItemCount",
  b"()I", true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#getMaxItemCount()>
pub fn PromptVerticalListContentView::max_item_count() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view__max_item_count.invoke_static_i32_0()
  value
}

///|
pub fn PromptVerticalListContentView::max_item_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PromptVerticalListContentView::write_to_parcel(
  self : PromptVerticalListContentView,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_prompt_vertical_list_content_view__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PromptVerticalListContentView::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptVerticalListContentView::cast(
  obj : T,
) -> PromptVerticalListContentView? {
  @JniRuntime.cast(obj.as_jobject())
}
