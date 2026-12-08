///|
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Ljava/nio/charset/Charset;>;
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset>
/// java: java.nio.charset.Charset
pub struct Charset(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Charset with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Charset with fn from_jobject(obj) {
  Charset(obj)
}

///|
pub impl @JniRuntime.JavaObject for Charset with fn static_class_name() {
  Some(b"java/nio/charset/Charset")
}

///|
pub impl Eq for Charset with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Charset with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Charset with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Charset with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Charset with Eq::{equal, not_equal}

///|
pub extend Charset with Hash::{hash_combine, hash}

///|
pub extend Charset with Show::{output, to_string}

///|
pub impl @debug.Debug for Charset with fn to_repr(self) {
  @debug.Repr::opaque_("Charset", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Charset with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharset {
  fn as_charset(Self) -> Charset
}

///|
pub impl IsCharset for Charset with fn as_charset(self) {
  self
}

///|
pub extend Charset with IsCharset::{as_charset}

///|
pub impl @JavaLang.IsComparable for Charset with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Charset with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Charset with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Charset with @JavaLang.IsObject::{as_object}

///|
let m_charset__aliases : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"aliases", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#aliases()>
pub fn Charset::aliases(self : Charset) -> @JniRuntime.JObject? {
  let value = m_charset__aliases.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_charset__available_charsets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"availableCharsets", b"()Ljava/util/SortedMap;",
  true,
)

///|
/// signature: ()Ljava/util/SortedMap<Ljava/lang/String;Ljava/nio/charset/Charset;>;
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#availableCharsets()>
pub fn Charset::available_charsets() -> @JniRuntime.JObject? {
  let value = m_charset__available_charsets.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_charset__can_encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"canEncode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#canEncode()>
pub fn Charset::can_encode(self : Charset) -> Bool {
  let value = m_charset__can_encode.invoke_bool_0(self.0)
  value
}

///|
let m_charset__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"compareTo", b"(Ljava/nio/charset/Charset;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#compareTo(java.nio.charset.Charset)>
pub fn[T : IsCharset] Charset::compare_to(self : Charset, that : T) -> Int32 {
  let value = m_charset__compare_to.invoke_i32_obj(
    self.0,
    that.as_charset().as_jobject(),
  )
  value
}

///|
let m_charset__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"contains", b"(Ljava/nio/charset/Charset;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#contains(java.nio.charset.Charset)>
pub fn[T : IsCharset] Charset::contains(self : Charset, arg0 : T) -> Bool {
  let value = m_charset__contains.invoke_bool_obj(
    self.0,
    arg0.as_charset().as_jobject(),
  )
  value
}

///|
let m_charset__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"decode", b"(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#decode(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Charset::decode(
  self : Charset,
  bb : T,
) -> @JavaNio.CharBuffer? {
  let value = m_charset__decode.invoke_obj_obj(
    self.0,
    bb.as_byte_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaNio.CharBuffer::from_jobject(obj))
  }
}

///|
let m_charset__default_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"defaultCharset", b"()Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#defaultCharset()>
pub fn Charset::default_charset() -> Charset? {
  let value = m_charset__default_charset.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let m_charset__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"displayName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#displayName()>
pub fn Charset::display_name(self : Charset) -> String? {
  let value = m_charset__display_name.invoke_string_0(self.0)
  value
}

///|
let m_charset__display_name_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"displayName", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#displayName(java.util.Locale)>
pub fn Charset::display_name_locale(
  self : Charset,
  locale : @JniRuntime.JObject,
) -> String? {
  let value = m_charset__display_name_locale.invoke_string_obj(
    self.0,
    locale.as_jobject(),
  )
  value
}

///|
let m_charset__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"encode", b"(Ljava/lang/String;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#encode(java.lang.String)>
pub fn Charset::encode(self : Charset, str : String) -> @JavaNio.ByteBuffer? {
  let args = m_charset__encode.borrow_args(1)
  args.set_string(0, str)
  let value = m_charset__encode.invoke_obj(self.0, args)
  args.drop_locals()
  m_charset__encode.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_charset__encode_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"encode", b"(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#encode(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] Charset::encode_char_buffer(
  self : Charset,
  cb : T,
) -> @JavaNio.ByteBuffer? {
  let value = m_charset__encode_char_buffer.invoke_obj_obj(
    self.0,
    cb.as_char_buffer().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaNio.ByteBuffer::from_jobject(obj))
  }
}

///|
let m_charset__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Charset::equals(self : Charset, ob : T) -> Bool {
  let value = m_charset__equals.invoke_bool_obj(
    self.0,
    ob.as_object().as_jobject(),
  )
  value
}

///|
let m_charset__for_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"forName", b"(Ljava/lang/String;)Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#forName(java.lang.String)>
pub fn Charset::for_name(charset_name : String) -> Charset? {
  let args = m_charset__for_name.borrow_args(1)
  args.set_string(0, charset_name)
  let value = m_charset__for_name.invoke_static_obj(args)
  args.drop_locals()
  m_charset__for_name.release_args()
  match value {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let m_charset__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#hashCode()>
pub fn Charset::hash_code(self : Charset) -> Int32 {
  let value = m_charset__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_charset__is_registered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"isRegistered", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#isRegistered()>
pub fn Charset::is_registered(self : Charset) -> Bool {
  let value = m_charset__is_registered.invoke_bool_0(self.0)
  value
}

///|
let m_charset__is_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"isSupported", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#isSupported(java.lang.String)>
pub fn Charset::is_supported(charset_name : String) -> Bool {
  let args = m_charset__is_supported.borrow_args(1)
  args.set_string(0, charset_name)
  let value = m_charset__is_supported.invoke_static_bool(args)
  args.drop_locals()
  m_charset__is_supported.release_args()
  value
}

///|
let m_charset__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#name()>
pub fn Charset::name(self : Charset) -> String? {
  let value = m_charset__name.invoke_string_0(self.0)
  value
}

///|
let m_charset__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"<init>", b"(Ljava/lang/String;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#Charset(java.lang.String,%20java.lang.String[])>
pub fn Charset::new(
  canonical_name : String,
  aliases : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Charset {
  let args = m_charset__new.borrow_args(2)
  args.set_string(0, canonical_name)
  let held1 = aliases.as_jobject()
  args.set_obj(1, held1)
  let made = m_charset__new.invoke_new(args)
  args.drop_locals()
  m_charset__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Charset::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Charset::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_charset__new_decoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"newDecoder", b"()Ljava/nio/charset/CharsetDecoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#newDecoder()>
pub fn Charset::new_decoder(self : Charset) -> CharsetDecoder? {
  let value = m_charset__new_decoder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharsetDecoder::from_jobject(obj))
  }
}

///|
let m_charset__new_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"newEncoder", b"()Ljava/nio/charset/CharsetEncoder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#newEncoder()>
pub fn Charset::new_encoder(self : Charset) -> CharsetEncoder? {
  let value = m_charset__new_encoder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CharsetEncoder::from_jobject(obj))
  }
}

///|
let m_charset__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/Charset", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/Charset#toString()>
pub fn Charset::to_string_(self : Charset) -> String? {
  let value = m_charset__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Charset::cast(obj : T) -> Charset? {
  @JniRuntime.cast(obj.as_jobject())
}
