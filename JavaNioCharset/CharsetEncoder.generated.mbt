///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder>
/// java: java.nio.charset.CharsetEncoder
pub struct CharsetEncoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharsetEncoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharsetEncoder with fn from_jobject(obj) {
  CharsetEncoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharsetEncoder with fn static_class_name() {
  Some(b"java/nio/charset/CharsetEncoder")
}

///|
pub impl Eq for CharsetEncoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharsetEncoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharsetEncoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharsetEncoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharsetEncoder with Eq::{equal, not_equal}

///|
pub extend CharsetEncoder with Hash::{hash_combine, hash}

///|
pub extend CharsetEncoder with Show::{output, to_string}

///|
pub impl @debug.Debug for CharsetEncoder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharsetEncoder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharsetEncoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharsetEncoder {
  fn as_charset_encoder(Self) -> CharsetEncoder
}

///|
pub impl IsCharsetEncoder for CharsetEncoder with fn as_charset_encoder(self) {
  self
}

///|
pub extend CharsetEncoder with IsCharsetEncoder::{as_charset_encoder}

///|
pub impl @JavaLang.IsObject for CharsetEncoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharsetEncoder with @JavaLang.IsObject::{as_object}

///|
let m_charset_encoder__average_bytes_per_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"averageBytesPerChar", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#averageBytesPerChar()>
pub fn CharsetEncoder::average_bytes_per_char(self : CharsetEncoder) -> Float {
  let value = m_charset_encoder__average_bytes_per_char.invoke_f32_0(self.0)
  value
}

///|
let m_charset_encoder__can_encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"canEncode", b"(Ljava/lang/CharSequence;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#canEncode(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CharsetEncoder::can_encode(
  self : CharsetEncoder,
  cs : T,
) -> Bool {
  let value = m_charset_encoder__can_encode.invoke_bool_obj(
    self.0,
    cs.to_char_sequence(),
  )
  value
}

///|
let m_charset_encoder__can_encode_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"canEncode", b"(C)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#canEncode(char)>
pub fn CharsetEncoder::can_encode_char(
  self : CharsetEncoder,
  c : UInt16,
) -> Bool {
  let args = m_charset_encoder__can_encode_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_charset_encoder__can_encode_char.invoke_bool(self.0, args)
  m_charset_encoder__can_encode_char.release_args()
  value
}

///|
let m_charset_encoder__charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"charset", b"()Ljava/nio/charset/Charset;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#charset()>
pub fn CharsetEncoder::charset(self : CharsetEncoder) -> Charset? {
  let value = m_charset_encoder__charset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let m_charset_encoder__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"encode", b"(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#encode(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] CharsetEncoder::encode(
  self : CharsetEncoder,
  in_ : T,
) -> @JavaNio.ByteBuffer? raise @JniRuntime.JniError {
  let value = m_charset_encoder__encode.invoke_obj_obj(
    self.0,
    in_.as_char_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_charset_encoder__encode_byte_buffer_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"encode", b"(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#encode(java.nio.CharBuffer,%20java.nio.ByteBuffer,%20boolean)>
pub fn[T0 : @JavaNio.IsCharBuffer, T1 : @JavaNio.IsByteBuffer] CharsetEncoder::encode_byte_buffer_bool(
  self : CharsetEncoder,
  in_ : T0,
  out : T1,
  end_of_input : Bool,
) -> CoderResult? {
  let args = m_charset_encoder__encode_byte_buffer_bool.borrow_args(3)
  let held0 = in_.as_char_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = out.as_byte_buffer().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, end_of_input)
  let value = m_charset_encoder__encode_byte_buffer_bool.invoke_obj(
    self.0,
    args,
  )
  m_charset_encoder__encode_byte_buffer_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_encoder__encode_loop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"encodeLoop", b"(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#encodeLoop(java.nio.CharBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsCharBuffer, T1 : @JavaNio.IsByteBuffer] CharsetEncoder::encode_loop(
  self : CharsetEncoder,
  arg0 : T0,
  arg1 : T1,
) -> CoderResult? {
  let value = m_charset_encoder__encode_loop.invoke_obj_obj_obj(
    self.0,
    arg0.as_char_buffer().as_jobject(),
    arg1.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_encoder__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"flush", b"(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#flush(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] CharsetEncoder::flush(
  self : CharsetEncoder,
  out : T,
) -> CoderResult? {
  let value = m_charset_encoder__flush.invoke_obj_obj(
    self.0,
    out.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_encoder__impl_flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"implFlush", b"(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#implFlush(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] CharsetEncoder::impl_flush(
  self : CharsetEncoder,
  out : T,
) -> CoderResult? {
  let value = m_charset_encoder__impl_flush.invoke_obj_obj(
    self.0,
    out.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CoderResult::from_jobject(obj))
  }
}

///|
let m_charset_encoder__impl_on_malformed_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"implOnMalformedInput", b"(Ljava/nio/charset/CodingErrorAction;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#implOnMalformedInput(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetEncoder::impl_on_malformed_input(
  self : CharsetEncoder,
  new_action : T,
) -> Unit {
  m_charset_encoder__impl_on_malformed_input.invoke_void_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
}

///|
let m_charset_encoder__impl_on_unmappable_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"implOnUnmappableCharacter", b"(Ljava/nio/charset/CodingErrorAction;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#implOnUnmappableCharacter(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetEncoder::impl_on_unmappable_character(
  self : CharsetEncoder,
  new_action : T,
) -> Unit {
  m_charset_encoder__impl_on_unmappable_character.invoke_void_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
}

///|
let m_charset_encoder__impl_replace_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"implReplaceWith", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#implReplaceWith(byte[])>
pub fn CharsetEncoder::impl_replace_with(
  self : CharsetEncoder,
  new_replacement : @JniRuntime.JByteArray,
) -> Unit {
  m_charset_encoder__impl_replace_with.invoke_void_obj(
    self.0,
    new_replacement.as_jobject(),
  )
}

///|
let m_charset_encoder__impl_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"implReset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#implReset()>
pub fn CharsetEncoder::impl_reset(self : CharsetEncoder) -> Unit {
  m_charset_encoder__impl_reset.invoke_void_0(self.0)
}

///|
let m_charset_encoder__is_legal_replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"isLegalReplacement", b"([B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#isLegalReplacement(byte[])>
pub fn CharsetEncoder::is_legal_replacement(
  self : CharsetEncoder,
  repl : @JniRuntime.JByteArray,
) -> Bool {
  let value = m_charset_encoder__is_legal_replacement.invoke_bool_obj(
    self.0,
    repl.as_jobject(),
  )
  value
}

///|
let m_charset_encoder__malformed_input_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"malformedInputAction", b"()Ljava/nio/charset/CodingErrorAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#malformedInputAction()>
pub fn CharsetEncoder::malformed_input_action(
  self : CharsetEncoder,
) -> CodingErrorAction? {
  let value = m_charset_encoder__malformed_input_action.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
let m_charset_encoder__max_bytes_per_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"maxBytesPerChar", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#maxBytesPerChar()>
pub fn CharsetEncoder::max_bytes_per_char(self : CharsetEncoder) -> Float {
  let value = m_charset_encoder__max_bytes_per_char.invoke_f32_0(self.0)
  value
}

///|
let m_charset_encoder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"<init>", b"(Ljava/nio/charset/Charset;FF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#CharsetEncoder(java.nio.charset.Charset,%20float,%20float)>
pub fn[T : IsCharset] CharsetEncoder::new(
  cs : T,
  average_bytes_per_char : Float,
  max_bytes_per_char : Float,
) -> CharsetEncoder {
  let args = m_charset_encoder__new.borrow_args(3)
  let held0 = cs.as_charset().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, average_bytes_per_char)
  args.set_f32(2, max_bytes_per_char)
  let made = m_charset_encoder__new.invoke_new(args)
  m_charset_encoder__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => CharsetEncoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharsetEncoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_charset_encoder__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"<init>", b"(Ljava/nio/charset/Charset;FF[B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#CharsetEncoder(java.nio.charset.Charset,%20float,%20float,%20byte[])>
pub fn[T : IsCharset] CharsetEncoder::new_array_byte(
  cs : T,
  average_bytes_per_char : Float,
  max_bytes_per_char : Float,
  replacement : @JniRuntime.JByteArray,
) -> CharsetEncoder {
  let args = m_charset_encoder__new_array_byte.borrow_args(4)
  let held0 = cs.as_charset().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, average_bytes_per_char)
  args.set_f32(2, max_bytes_per_char)
  let held3 = replacement.as_jobject()
  args.set_obj(3, held3)
  let made = m_charset_encoder__new_array_byte.invoke_new(args)
  m_charset_encoder__new_array_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => CharsetEncoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharsetEncoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_charset_encoder__on_malformed_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"onMalformedInput", b"(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#onMalformedInput(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetEncoder::on_malformed_input(
  self : CharsetEncoder,
  new_action : T,
) -> CharsetEncoder? {
  let value = m_charset_encoder__on_malformed_input.invoke_obj_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharsetEncoder::from_jobject(obj))
  }
}

///|
let m_charset_encoder__on_unmappable_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"onUnmappableCharacter", b"(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#onUnmappableCharacter(java.nio.charset.CodingErrorAction)>
pub fn[T : IsCodingErrorAction] CharsetEncoder::on_unmappable_character(
  self : CharsetEncoder,
  new_action : T,
) -> CharsetEncoder? {
  let value = m_charset_encoder__on_unmappable_character.invoke_obj_obj(
    self.0,
    new_action.as_coding_error_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharsetEncoder::from_jobject(obj))
  }
}

///|
let m_charset_encoder__replace_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"replaceWith", b"([B)Ljava/nio/charset/CharsetEncoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#replaceWith(byte[])>
pub fn CharsetEncoder::replace_with(
  self : CharsetEncoder,
  new_replacement : @JniRuntime.JByteArray,
) -> CharsetEncoder? {
  let value = m_charset_encoder__replace_with.invoke_obj_obj(
    self.0,
    new_replacement.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CharsetEncoder::from_jobject(obj))
  }
}

///|
let m_charset_encoder__replacement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"replacement", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#replacement()>
pub fn CharsetEncoder::replacement(
  self : CharsetEncoder,
) -> @JniRuntime.JByteArray? {
  let value = m_charset_encoder__replacement.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_charset_encoder__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"reset", b"()Ljava/nio/charset/CharsetEncoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#reset()>
pub fn CharsetEncoder::reset(self : CharsetEncoder) -> CharsetEncoder? {
  let value = m_charset_encoder__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharsetEncoder::from_jobject(obj))
  }
}

///|
let m_charset_encoder__unmappable_character_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharsetEncoder", b"unmappableCharacterAction", b"()Ljava/nio/charset/CodingErrorAction;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharsetEncoder#unmappableCharacterAction()>
pub fn CharsetEncoder::unmappable_character_action(
  self : CharsetEncoder,
) -> CodingErrorAction? {
  let value = m_charset_encoder__unmappable_character_action.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(CodingErrorAction::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharsetEncoder::cast(
  obj : T,
) -> CharsetEncoder? {
  @JniRuntime.cast(obj.as_jobject())
}
