///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder>
/// java: android.speech.RecognitionPart$Builder
pub struct RecognitionPart_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecognitionPart_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecognitionPart_Builder with fn from_jobject(
  obj,
) {
  RecognitionPart_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecognitionPart_Builder with fn static_class_name() {
  Some(b"android/speech/RecognitionPart$Builder")
}

///|
pub impl Eq for RecognitionPart_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecognitionPart_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecognitionPart_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecognitionPart_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecognitionPart_Builder with Eq::{equal, not_equal}

///|
pub extend RecognitionPart_Builder with Hash::{hash_combine, hash}

///|
pub extend RecognitionPart_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RecognitionPart_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecognitionPart_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecognitionPart_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecognitionPart_Builder {
  fn as_recognition_part_builder(Self) -> RecognitionPart_Builder
}

///|
pub impl IsRecognitionPart_Builder for RecognitionPart_Builder with fn as_recognition_part_builder(
  self,
) {
  self
}

///|
pub extend RecognitionPart_Builder with IsRecognitionPart_Builder::{
  as_recognition_part_builder,
}

///|
pub impl @JavaLang.IsObject for RecognitionPart_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecognitionPart_Builder with @JavaLang.IsObject::{as_object}

///|
let m_recognition_part_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"build", b"()Landroid/speech/RecognitionPart;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#build()>
pub fn RecognitionPart_Builder::build(
  self : RecognitionPart_Builder,
) -> RecognitionPart raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionPart::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionPart::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#Builder(java.lang.String)>
pub fn RecognitionPart_Builder::new(
  raw_text : String,
) -> RecognitionPart_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_recognition_part_builder__new.borrow_args(1)
  args.set_string(0, raw_text)
  let made = m_recognition_part_builder__new.invoke_new(args)
  args.drop_locals()
  m_recognition_part_builder__new.release_args()
  match made {
    Some(obj) => RecognitionPart_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecognitionPart_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RecognitionPart_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part_builder__set_confidence_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"setConfidenceLevel", b"(I)Landroid/speech/RecognitionPart$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#setConfidenceLevel(int)>
pub fn RecognitionPart_Builder::set_confidence_level(
  self : RecognitionPart_Builder,
  value : Int32,
) -> RecognitionPart_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part_builder__set_confidence_level.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionPart_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionPart_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart_Builder::set_confidence_level_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part_builder__set_formatted_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"setFormattedText", b"(Ljava/lang/String;)Landroid/speech/RecognitionPart$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#setFormattedText(java.lang.String)>
pub fn RecognitionPart_Builder::set_formatted_text(
  self : RecognitionPart_Builder,
  value : String,
) -> RecognitionPart_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_recognition_part_builder__set_formatted_text.borrow_args(1)
  args.set_string(0, value)
  let value = m_recognition_part_builder__set_formatted_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_recognition_part_builder__set_formatted_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionPart_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionPart_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart_Builder::set_formatted_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part_builder__set_raw_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"setRawText", b"(Ljava/lang/String;)Landroid/speech/RecognitionPart$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#setRawText(java.lang.String)>
pub fn RecognitionPart_Builder::set_raw_text(
  self : RecognitionPart_Builder,
  value : String,
) -> RecognitionPart_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_recognition_part_builder__set_raw_text.borrow_args(1)
  args.set_string(0, value)
  let value = m_recognition_part_builder__set_raw_text.invoke_obj(self.0, args)
  args.drop_locals()
  m_recognition_part_builder__set_raw_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionPart_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionPart_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart_Builder::set_raw_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_recognition_part_builder__set_timestamp_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/speech/RecognitionPart$Builder", b"setTimestampMillis", b"(J)Landroid/speech/RecognitionPart$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/speech/RecognitionPart.Builder#setTimestampMillis(long)>
pub fn RecognitionPart_Builder::set_timestamp_millis(
  self : RecognitionPart_Builder,
  value : Int64,
) -> RecognitionPart_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_recognition_part_builder__set_timestamp_millis.invoke_obj_i64(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RecognitionPart_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RecognitionPart_Builder::from_jobject(obj)
  }
}

///|
pub fn RecognitionPart_Builder::set_timestamp_millis_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecognitionPart_Builder::cast(
  obj : T,
) -> RecognitionPart_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
