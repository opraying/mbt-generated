///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute>
/// java: android.view.inputmethod.TextAttribute
pub struct TextAttribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextAttribute with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextAttribute with fn from_jobject(obj) {
  TextAttribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextAttribute with fn static_class_name() {
  Some(b"android/view/inputmethod/TextAttribute")
}

///|
pub impl Eq for TextAttribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextAttribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextAttribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextAttribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextAttribute with Eq::{equal, not_equal}

///|
pub extend TextAttribute with Hash::{hash_combine, hash}

///|
pub extend TextAttribute with Show::{output, to_string}

///|
pub impl @debug.Debug for TextAttribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextAttribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextAttribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextAttribute {
  fn as_text_attribute(Self) -> TextAttribute
}

///|
pub impl IsTextAttribute for TextAttribute with fn as_text_attribute(self) {
  self
}

///|
pub extend TextAttribute with IsTextAttribute::{as_text_attribute}

///|
pub impl @AndroidOs.IsParcelable for TextAttribute with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TextAttribute with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for TextAttribute with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextAttribute with @JavaLang.IsObject::{as_object}

///|
let f_text_attribute__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/TextAttribute", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/TextAttribute;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute#CREATOR>
pub fn TextAttribute::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_text_attribute__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TextAttribute::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute#describeContents()>
pub fn TextAttribute::describe_contents(
  self : TextAttribute,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn TextAttribute::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute", b"getExtras", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute#getExtras()>
pub fn TextAttribute::extras(
  self : TextAttribute,
) -> @AndroidOs.PersistableBundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
pub fn TextAttribute::extras_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute__text_conversion_suggestions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute", b"getTextConversionSuggestions", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute#getTextConversionSuggestions()>
pub fn TextAttribute::text_conversion_suggestions(
  self : TextAttribute,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_text_attribute__text_conversion_suggestions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn TextAttribute::text_conversion_suggestions_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_text_attribute__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/TextAttribute", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/TextAttribute#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TextAttribute::write_to_parcel(
  self : TextAttribute,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_text_attribute__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TextAttribute::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextAttribute::cast(
  obj : T,
) -> TextAttribute? {
  @JniRuntime.cast(obj.as_jobject())
}
