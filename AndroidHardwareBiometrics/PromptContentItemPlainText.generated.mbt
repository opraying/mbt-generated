///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemPlainText>
/// java: android.hardware.biometrics.PromptContentItemPlainText
pub struct PromptContentItemPlainText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptContentItemPlainText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItemPlainText with fn from_jobject(
  obj,
) {
  PromptContentItemPlainText(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptContentItemPlainText with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptContentItemPlainText")
}

///|
pub impl Eq for PromptContentItemPlainText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptContentItemPlainText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptContentItemPlainText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptContentItemPlainText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptContentItemPlainText with Eq::{equal, not_equal}

///|
pub extend PromptContentItemPlainText with Hash::{hash_combine, hash}

///|
pub extend PromptContentItemPlainText with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptContentItemPlainText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PromptContentItemPlainText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptContentItemPlainText with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptContentItemPlainText {
  fn as_prompt_content_item_plain_text(Self) -> PromptContentItemPlainText
}

///|
pub impl IsPromptContentItemPlainText for PromptContentItemPlainText with fn as_prompt_content_item_plain_text(
  self,
) {
  self
}

///|
pub extend PromptContentItemPlainText with IsPromptContentItemPlainText::{
  as_prompt_content_item_plain_text,
}

///|
pub impl IsPromptContentItem for PromptContentItemPlainText with fn as_prompt_content_item(
  self,
) {
  PromptContentItem::from_jobject(self.0)
}

///|
pub extend PromptContentItemPlainText with IsPromptContentItem::{
  as_prompt_content_item,
}

///|
pub impl @AndroidOs.IsParcelable for PromptContentItemPlainText with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PromptContentItemPlainText with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for PromptContentItemPlainText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptContentItemPlainText with @JavaLang.IsObject::{as_object}

///|
let f_prompt_content_item_plain_text__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/hardware/biometrics/PromptContentItemPlainText", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/hardware/biometrics/PromptContentItemPlainText;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemPlainText#CREATOR>
pub fn PromptContentItemPlainText::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_prompt_content_item_plain_text__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PromptContentItemPlainText::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_plain_text__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemPlainText", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemPlainText#describeContents()>
pub fn PromptContentItemPlainText::describe_contents(
  self : PromptContentItemPlainText,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_content_item_plain_text__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PromptContentItemPlainText::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_plain_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemPlainText", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemPlainText#PromptContentItemPlainText(java.lang.String)>
pub fn PromptContentItemPlainText::new(
  text : String,
) -> PromptContentItemPlainText raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_prompt_content_item_plain_text__new.borrow_args(1)
  args.set_string(0, text)
  let made = m_prompt_content_item_plain_text__new.invoke_new(args)
  args.drop_locals()
  m_prompt_content_item_plain_text__new.release_args()
  match made {
    Some(obj) => PromptContentItemPlainText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PromptContentItemPlainText::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn PromptContentItemPlainText::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_content_item_plain_text__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptContentItemPlainText", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptContentItemPlainText#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PromptContentItemPlainText::write_to_parcel(
  self : PromptContentItemPlainText,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_prompt_content_item_plain_text__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PromptContentItemPlainText::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptContentItemPlainText::cast(
  obj : T,
) -> PromptContentItemPlainText? {
  @JniRuntime.cast(obj.as_jobject())
}
