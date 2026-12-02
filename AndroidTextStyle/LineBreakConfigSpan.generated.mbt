/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan>
/// java: android.text.style.LineBreakConfigSpan
pub struct LineBreakConfigSpan(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LineBreakConfigSpan with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LineBreakConfigSpan with from_jobject(obj) {
  LineBreakConfigSpan(obj)
}

pub impl @JniRuntime.JavaObject for LineBreakConfigSpan with static_class_name() {
  Some(b"android/text/style/LineBreakConfigSpan")
}

pub impl Eq for LineBreakConfigSpan with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LineBreakConfigSpan with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LineBreakConfigSpan with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LineBreakConfigSpan with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LineBreakConfigSpan with Eq::{equal, not_equal}

pub extend LineBreakConfigSpan with Hash::{hash_combine, hash}

pub extend LineBreakConfigSpan with Show::{output, to_string}

pub impl @debug.Debug for LineBreakConfigSpan with to_repr(self) {
  @debug.Repr::opaque_("LineBreakConfigSpan", @debug.Repr::literal(self.0.to_string()))
}

pub extend LineBreakConfigSpan with @debug.Debug::{to_repr}

pub(open) trait IsLineBreakConfigSpan {
  as_line_break_config_span(Self) -> LineBreakConfigSpan
}

pub impl IsLineBreakConfigSpan for LineBreakConfigSpan with as_line_break_config_span(self) {
  self
}

pub extend LineBreakConfigSpan with IsLineBreakConfigSpan::{as_line_break_config_span}

pub impl @AndroidOs.IsParcelable for LineBreakConfigSpan with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend LineBreakConfigSpan with @AndroidOs.IsParcelable::{as_parcelable}

pub impl @AndroidText.IsParcelableSpan for LineBreakConfigSpan with as_parcelable_span(self) {
  @AndroidText.ParcelableSpan::from_jobject(self.0)
}

pub extend LineBreakConfigSpan with @AndroidText.IsParcelableSpan::{as_parcelable_span}

pub impl @JavaLang.IsObject for LineBreakConfigSpan with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LineBreakConfigSpan with @JavaLang.IsObject::{as_object}

let f_line_break_config_span__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/text/style/LineBreakConfigSpan", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/text/style/LineBreakConfigSpan;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#CREATOR>
pub fn LineBreakConfigSpan::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_line_break_config_span__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

pub fn LineBreakConfigSpan::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__create_no_break_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"createNoBreakSpan", b"()Landroid/text/style/LineBreakConfigSpan;", true)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#createNoBreakSpan()>
pub fn LineBreakConfigSpan::create_no_break_span() -> LineBreakConfigSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__create_no_break_span.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LineBreakConfigSpan::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LineBreakConfigSpan::from_jobject(obj)
  }
}
pub fn LineBreakConfigSpan::create_no_break_span_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__create_no_hyphenation_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"createNoHyphenationSpan", b"()Landroid/text/style/LineBreakConfigSpan;", true)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#createNoHyphenationSpan()>
pub fn LineBreakConfigSpan::create_no_hyphenation_span() -> LineBreakConfigSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__create_no_hyphenation_span.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LineBreakConfigSpan::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LineBreakConfigSpan::from_jobject(obj)
  }
}
pub fn LineBreakConfigSpan::create_no_hyphenation_span_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"describeContents", b"()I", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#describeContents()>
pub fn LineBreakConfigSpan::describe_contents(self : LineBreakConfigSpan) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn LineBreakConfigSpan::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LineBreakConfigSpan::equals(self : LineBreakConfigSpan, o : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}
pub fn LineBreakConfigSpan::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"hashCode", b"()I", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#hashCode()>
pub fn LineBreakConfigSpan::hash_code(self : LineBreakConfigSpan) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__hash_code.invoke_i32_0(self.0)
  value
}
pub fn LineBreakConfigSpan::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"getLineBreakConfig", b"()Landroid/graphics/text/LineBreakConfig;", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#getLineBreakConfig()>
pub fn LineBreakConfigSpan::line_break_config(self : LineBreakConfigSpan) -> @AndroidGraphicsText.LineBreakConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__line_break_config.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsText.LineBreakConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphicsText.LineBreakConfig::from_jobject(obj)
  }
}
pub fn LineBreakConfigSpan::line_break_config_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"<init>", b"(Landroid/graphics/text/LineBreakConfig;)V", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#LineBreakConfigSpan(android.graphics.text.LineBreakConfig)>
pub fn[T : @AndroidGraphicsText.IsLineBreakConfig] LineBreakConfigSpan::new(line_break_config : T) -> LineBreakConfigSpan raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_line_break_config_span__new.invoke_new_obj(line_break_config.as_line_break_config().as_jobject())
  match made {
    Some(obj) => LineBreakConfigSpan::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineBreakConfigSpan::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn LineBreakConfigSpan::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__span_type_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"getSpanTypeId", b"()I", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#getSpanTypeId()>
pub fn LineBreakConfigSpan::span_type_id(self : LineBreakConfigSpan) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__span_type_id.invoke_i32_0(self.0)
  value
}
pub fn LineBreakConfigSpan::span_type_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"toString", b"()Ljava/lang/String;", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#toString()>
pub fn LineBreakConfigSpan::to_string_(self : LineBreakConfigSpan) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_line_break_config_span__to_string_.invoke_string_0(self.0)
  value
}
pub fn LineBreakConfigSpan::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

let m_line_break_config_span__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/style/LineBreakConfigSpan", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/style/LineBreakConfigSpan#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LineBreakConfigSpan::write_to_parcel(self : LineBreakConfigSpan, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_line_break_config_span__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_line_break_config_span__write_to_parcel.invoke_void(self.0, args)
  m_line_break_config_span__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn LineBreakConfigSpan::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

pub fn[T : @JniRuntime.JavaObject] LineBreakConfigSpan::cast(obj : T) -> LineBreakConfigSpan? {
  @JniRuntime.cast(obj.as_jobject())
}

