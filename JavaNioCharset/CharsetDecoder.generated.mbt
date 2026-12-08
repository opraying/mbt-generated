///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder>
/// java: java.nio.charset.CharsetDecoder
pub struct CharsetDecoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharsetDecoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharsetDecoder with fn from_jobject(obj) {
  CharsetDecoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharsetDecoder with fn static_class_name() {
  Some(b"java/nio/charset/CharsetDecoder")
}

///|
pub impl Eq for CharsetDecoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharsetDecoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharsetDecoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharsetDecoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharsetDecoder with Eq::{equal, not_equal}

///|
pub extend CharsetDecoder with Hash::{hash_combine, hash}

///|
pub extend CharsetDecoder with Show::{output, to_string}

///|
pub impl @debug.Debug for CharsetDecoder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharsetDecoder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharsetDecoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharsetDecoder {
  fn as_charset_decoder(Self) -> CharsetDecoder
}

///|
pub impl IsCharsetDecoder for CharsetDecoder with fn as_charset_decoder(self) {
  self
}

///|
pub extend CharsetDecoder with IsCharsetDecoder::{as_charset_decoder}

///|
pub impl @JavaLang.IsObject for CharsetDecoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharsetDecoder with @JavaLang.IsObject::{as_object}

///|
let m_charset_decoder__average_chars_per_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"averageCharsPerByte", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#averageCharsPerByte()>
pub fn CharsetDecoder::average_chars_per_byte(self : CharsetDecoder) -> Float {
  let value = m_charset_decoder__average_chars_per_byte.invoke_f32_0(self.0)
  value
}

///|
let m_charset_decoder__charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"charset", b"()Ljava/nio/charset/Charset;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#charset()>
pub fn CharsetDecoder::charset(self : CharsetDecoder) -> Charset? {
  let value = m_charset_decoder__charset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let m_charset_decoder__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"decode", b"(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#decode(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] CharsetDecoder::decode(
  self : CharsetDecoder,
  in_ : T,
) -> @JavaNio.CharBuffer? raise @JniRuntime.JniError {
  let value = m_charset_decoder__decode.invoke_obj_obj(
    self.0,
    in_.as_byte_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNio.CharBuffer::from_jobject(obj))
  }
}

///|
let m_charset_decoder__decode_char_buffer_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"decode", b"(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#decode(java.nio.ByteBuffer,%20java.nio.CharBuffer,%20boolean)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsCharBuffer] CharsetDecoder::decode_char_buffer_bool(
  self : CharsetDecoder,
  in_ : T0,
  out : T1,
  end_of_input : Bool,
) -> CoderResult? {
  let args = m_charset_decoder__decode_char_buffer_bool.borrow_args(3)
  let held0 = in_.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_char_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, end_of_input)
  let value = m_charset_decoder__decode_char_buffer_bool.invoke_obj(
    self.0,
    args,
  )
  m_charset_decoder__decode_char_buffer_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_decoder__decode_loop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"decodeLoop", b"(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#decodeLoop(java.nio.ByteBuffer,%20java.nio.CharBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsCharBuffer] CharsetDecoder::decode_loop(
  self : CharsetDecoder,
  arg0 : T0,
  arg1 : T1,
) -> CoderResult? {
  let value = m_charset_decoder__decode_loop.invoke_obj_obj_obj(
    self.0,
    arg0.as_byte_buffer().as_jobject(),
    arg1.as_char_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_decoder__detected_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"detectedCharset", b"()Ljava/nio/charset/Charset;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#detectedCharset()>
pub fn CharsetDecoder::detected_charset(self : CharsetDecoder) -> Charset? {
  let value = m_charset_decoder__detected_charset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let m_charset_decoder__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"flush", b"(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#flush(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] CharsetDecoder::flush(
  self : CharsetDecoder,
  out : T,
) -> CoderResult? {
  let value = m_charset_decoder__flush.invoke_obj_obj(
    self.0,
    out.as_char_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_decoder__impl_flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"implFlush", b"(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#implFlush(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] CharsetDecoder::impl_flush(
  self : CharsetDecoder,
  out : T,
) -> CoderResult? {
  let value = m_charset_decoder__impl_flush.invoke_obj_obj(
    self.0,
    out.as_char_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_decoder__impl_on_malformed_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"implOnMalformedInput", b"(Ljava/nio/charset/CodingErrorAction;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#implOnMalformedInput(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetDecoder::impl_on_malformed_input(
  self : CharsetDecoder,
  new_action : T,
) -> Unit {
  m_charset_decoder__impl_on_malformed_input.invoke_void_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
}

///|
let m_charset_decoder__impl_on_unmappable_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"implOnUnmappableCharacter", b"(Ljava/nio/charset/CodingErrorAction;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#implOnUnmappableCharacter(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetDecoder::impl_on_unmappable_character(
  self : CharsetDecoder,
  new_action : T,
) -> Unit {
  m_charset_decoder__impl_on_unmappable_character.invoke_void_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
}

///|
let m_charset_decoder__impl_replace_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"implReplaceWith", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#implReplaceWith(java.lang.String)>
pub fn CharsetDecoder::impl_replace_with(
  self : CharsetDecoder,
  new_replacement : String,
) -> Unit {
  let args = m_charset_decoder__impl_replace_with.borrow_args(1)
  args.set_string(0, new_replacement)
  m_charset_decoder__impl_replace_with.invoke_void(self.0, args)
  args.drop_locals()
  m_charset_decoder__impl_replace_with.release_args()
}

///|
let m_charset_decoder__impl_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"implReset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#implReset()>
pub fn CharsetDecoder::impl_reset(self : CharsetDecoder) -> Unit {
  m_charset_decoder__impl_reset.invoke_void_0(self.0)
}

///|
let m_charset_decoder__is_auto_detecting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"isAutoDetecting", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#isAutoDetecting()>
pub fn CharsetDecoder::is_auto_detecting(self : CharsetDecoder) -> Bool {
  let value = m_charset_decoder__is_auto_detecting.invoke_bool_0(self.0)
  value
}

///|
let m_charset_decoder__is_charset_detected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"isCharsetDetected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#isCharsetDetected()>
pub fn CharsetDecoder::is_charset_detected(self : CharsetDecoder) -> Bool {
  let value = m_charset_decoder__is_charset_detected.invoke_bool_0(self.0)
  value
}

///|
let m_charset_decoder__malformed_input_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"malformedInputAction", b"()Ljava/nio/charset/CodingErrorAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#malformedInputAction()>
pub fn CharsetDecoder::malformed_input_action(
  self : CharsetDecoder,
) -> CodingErrorAction? {
  let value = m_charset_decoder__malformed_input_action.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
let m_charset_decoder__max_chars_per_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"maxCharsPerByte", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#maxCharsPerByte()>
pub fn CharsetDecoder::max_chars_per_byte(self : CharsetDecoder) -> Float {
  let value = m_charset_decoder__max_chars_per_byte.invoke_f32_0(self.0)
  value
}

///|
let m_charset_decoder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"<init>", b"(Ljava/nio/charset/Charset;FF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#CharsetDecoder(java.nio.charset.Charset,%20float,%20float)>
pub fn[T : IsCharset] CharsetDecoder::new(
  cs : T,
  average_chars_per_byte : Float,
  max_chars_per_byte : Float,
) -> CharsetDecoder {
  let args = m_charset_decoder__new.borrow_args(3)
  let held0 = cs.as_charset().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, average_chars_per_byte)
  args.set_f32(2, max_chars_per_byte)
  let made = m_charset_decoder__new.invoke_new(args)
  m_charset_decoder__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => CharsetDecoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharsetDecoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_charset_decoder__on_malformed_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"onMalformedInput", b"(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#onMalformedInput(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetDecoder::on_malformed_input(
  self : CharsetDecoder,
  new_action : T,
) -> CharsetDecoder? {
  let value = m_charset_decoder__on_malformed_input.invoke_obj_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharsetDecoder::from_jobject(obj))
  }
}

///|
let m_charset_decoder__on_unmappable_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"onUnmappableCharacter", b"(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#onUnmappableCharacter(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetDecoder::on_unmappable_character(
  self : CharsetDecoder,
  new_action : T,
) -> CharsetDecoder? {
  let value = m_charset_decoder__on_unmappable_character.invoke_obj_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharsetDecoder::from_jobject(obj))
  }
}

///|
let m_charset_decoder__replace_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"replaceWith", b"(Ljava/lang/String;)Ljava/nio/charset/CharsetDecoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#replaceWith(java.lang.String)>
pub fn CharsetDecoder::replace_with(
  self : CharsetDecoder,
  new_replacement : String,
) -> CharsetDecoder? {
  let args = m_charset_decoder__replace_with.borrow_args(1)
  args.set_string(0, new_replacement)
  let value = m_charset_decoder__replace_with.invoke_obj(self.0, args)
  args.drop_locals()
  m_charset_decoder__replace_with.release_args()
  match value {
    None => None
    Some(obj) => Some(CharsetDecoder::from_jobject(obj))
  }
}

///|
let m_charset_decoder__replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"replacement", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#replacement()>
pub fn CharsetDecoder::replacement(self : CharsetDecoder) -> String? {
  let value = m_charset_decoder__replacement.invoke_string_0(self.0)
  value
}

///|
let m_charset_decoder__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"reset", b"()Ljava/nio/charset/CharsetDecoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#reset()>
pub fn CharsetDecoder::reset(self : CharsetDecoder) -> CharsetDecoder? {
  let value = m_charset_decoder__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharsetDecoder::from_jobject(obj))
  }
}

///|
let m_charset_decoder__unmappable_character_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetDecoder", b"unmappableCharacterAction", b"()Ljava/nio/charset/CodingErrorAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetDecoder#unmappableCharacterAction()>
pub fn CharsetDecoder::unmappable_character_action(
  self : CharsetDecoder,
) -> CodingErrorAction? {
  let value = m_charset_decoder__unmappable_character_action.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharsetDecoder::cast(
  obj : T,
) -> CharsetDecoder? {
  @JniRuntime.cast(obj.as_jobject())
}
