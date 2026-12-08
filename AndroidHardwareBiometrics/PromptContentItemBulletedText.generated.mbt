///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemBulletedText>
/// java: android.hardware.biometrics.PromptContentItemBulletedText
pub struct PromptContentItemBulletedText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentItemBulletedText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItemBulletedText with fn from_jobject(
  obj,
) {
  PromptContentItemBulletedText(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItemBulletedText with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptContentItemBulletedText")
}

///|
pub impl Eq for PromptContentItemBulletedText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentItemBulletedText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentItemBulletedText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentItemBulletedText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentItemBulletedText with Eq::{equal, not_equal}

///|
pub extend PromptContentItemBulletedText with Hash::{hash_combine, hash}

///|
pub extend PromptContentItemBulletedText with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptContentItemBulletedText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PromptContentItemBulletedText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentItemBulletedText with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptContentItemBulletedText {
  fn as_prompt_content_item_bulleted_text(Self) -> PromptContentItemBulletedText
}

///|
pub impl IsPromptContentItemBulletedText for PromptContentItemBulletedText with fn as_prompt_content_item_bulleted_text(
  self,
) {
  self
}

///|
pub extend PromptContentItemBulletedText with IsPromptContentItemBulletedText::{
  as_prompt_content_item_bulleted_text,
}

///|
pub impl IsPromptContentItem for PromptContentItemBulletedText with fn as_prompt_content_item(
  self,
) {
  PromptContentItem::from_jobject(self.0)
}

///|
pub extend PromptContentItemBulletedText with IsPromptContentItem::{
  as_prompt_content_item,
}

///|
pub impl @AndroidOs.IsParcelable for PromptContentItemBulletedText with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PromptContentItemBulletedText with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PromptContentItemBulletedText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentItemBulletedText with @JavaLang.IsObject::{as_object}

///|
let f_prompt_content_item_bulleted_text__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/biometrics/PromptContentItemBulletedText", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/biometrics/PromptContentItemBulletedText;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemBulletedText#CREATOR>
pub fn PromptContentItemBulletedText::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_prompt_content_item_bulleted_text__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PromptContentItemBulletedText::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_bulleted_text__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemBulletedText", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemBulletedText#describeContents()>
pub fn PromptContentItemBulletedText::describe_contents(
  self : PromptContentItemBulletedText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_item_bulleted_text__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PromptContentItemBulletedText::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_bulleted_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemBulletedText", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemBulletedText#PromptContentItemBulletedText(java.lang.String)>
pub fn PromptContentItemBulletedText::new(
  text : String,
) -> PromptContentItemBulletedText raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_prompt_content_item_bulleted_text__new.borrow_args(1)
  args.set_string(0, text)
  let made = m_prompt_content_item_bulleted_text__new.invoke_new(args)
  args.drop_locals()
  m_prompt_content_item_bulleted_text__new.release_args()
  match made {
    Some(obj) => PromptContentItemBulletedText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PromptContentItemBulletedText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PromptContentItemBulletedText::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_bulleted_text__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemBulletedText", b"writeToParcel",
  b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemBulletedText#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PromptContentItemBulletedText::write_to_parcel(
  self : PromptContentItemBulletedText,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_prompt_content_item_bulleted_text__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PromptContentItemBulletedText::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentItemBulletedText::cast(
  obj : T,
) -> PromptContentItemBulletedText? {
  @JniRuntime.cast(obj.as_jobject())
}
