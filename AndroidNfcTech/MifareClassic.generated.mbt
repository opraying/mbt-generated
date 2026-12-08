///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic>
/// java: android.nfc.tech.MifareClassic
pub struct MifareClassic(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MifareClassic with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MifareClassic with fn from_jobject(obj) {
  MifareClassic(obj)
}

///|
pub impl @JniRuntime.JavaObject for MifareClassic with fn static_class_name() {
  Some(b"android/nfc/tech/MifareClassic")
}

///|
pub impl Eq for MifareClassic with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MifareClassic with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MifareClassic with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MifareClassic with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MifareClassic with Eq::{equal, not_equal}

///|
pub extend MifareClassic with Hash::{hash_combine, hash}

///|
pub extend MifareClassic with Show::{output, to_string}

///|
pub impl @debug.Debug for MifareClassic with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MifareClassic",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MifareClassic with @debug.Debug::{to_repr}

///|
pub(open) trait IsMifareClassic {
  fn as_mifare_classic(Self) -> MifareClassic
}

///|
pub impl IsMifareClassic for MifareClassic with fn as_mifare_classic(self) {
  self
}

///|
pub extend MifareClassic with IsMifareClassic::{as_mifare_classic}

///|
pub impl IsTagTechnology for MifareClassic with fn as_tag_technology(self) {
  TagTechnology::from_jobject(self.0)
}

///|
pub extend MifareClassic with IsTagTechnology::{as_tag_technology}

///|
pub impl @JavaIo.IsCloseable for MifareClassic with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MifareClassic with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MifareClassic with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MifareClassic with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MifareClassic with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MifareClassic with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#BLOCK_SIZE>
pub const MifareClassic_BLOCK_SIZE : Int32 = 16

///|
let f_mifare_classic__key_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/tech/MifareClassic", b"KEY_DEFAULT", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#KEY_DEFAULT>
pub fn MifareClassic::get_key_default() -> @JniRuntime.JByteArray? {
  match f_mifare_classic__key_default.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_mifare_classic__key_mifare_application_directory : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/tech/MifareClassic", b"KEY_MIFARE_APPLICATION_DIRECTORY", b"[B",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#KEY_MIFARE_APPLICATION_DIRECTORY>
pub fn MifareClassic::get_key_mifare_application_directory() -> @JniRuntime.JByteArray? {
  match f_mifare_classic__key_mifare_application_directory.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_mifare_classic__key_nfc_forum : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/nfc/tech/MifareClassic", b"KEY_NFC_FORUM", b"[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#KEY_NFC_FORUM>
pub fn MifareClassic::get_key_nfc_forum() -> @JniRuntime.JByteArray? {
  match f_mifare_classic__key_nfc_forum.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#SIZE_1K>
pub const MifareClassic_SIZE_1K : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#SIZE_2K>
pub const MifareClassic_SIZE_2K : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#SIZE_4K>
pub const MifareClassic_SIZE_4K : Int32 = 4096

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#SIZE_MINI>
pub const MifareClassic_SIZE_MINI : Int32 = 320

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#TYPE_CLASSIC>
pub const MifareClassic_TYPE_CLASSIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#TYPE_PLUS>
pub const MifareClassic_TYPE_PLUS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#TYPE_PRO>
pub const MifareClassic_TYPE_PRO : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#TYPE_UNKNOWN>
pub const MifareClassic_TYPE_UNKNOWN : Int32 = -1

///|
let m_mifare_classic__authenticate_sector_with_key_a : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"authenticateSectorWithKeyA", b"(I[B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#authenticateSectorWithKeyA(int,%20byte[])>
pub fn MifareClassic::authenticate_sector_with_key_a(
  self : MifareClassic,
  sector_index : Int32,
  key : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  let args = m_mifare_classic__authenticate_sector_with_key_a.borrow_args(2)
  args.set_i32(0, sector_index)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let value = m_mifare_classic__authenticate_sector_with_key_a.invoke_bool(
    self.0,
    args,
  )
  m_mifare_classic__authenticate_sector_with_key_a.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_mifare_classic__authenticate_sector_with_key_b : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"authenticateSectorWithKeyB", b"(I[B)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#authenticateSectorWithKeyB(int,%20byte[])>
pub fn MifareClassic::authenticate_sector_with_key_b(
  self : MifareClassic,
  sector_index : Int32,
  key : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  let args = m_mifare_classic__authenticate_sector_with_key_b.borrow_args(2)
  args.set_i32(0, sector_index)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let value = m_mifare_classic__authenticate_sector_with_key_b.invoke_bool(
    self.0,
    args,
  )
  m_mifare_classic__authenticate_sector_with_key_b.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_mifare_classic__block_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getBlockCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getBlockCount()>
pub fn MifareClassic::block_count(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__block_count.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__block_to_sector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"blockToSector", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#blockToSector(int)>
pub fn MifareClassic::block_to_sector(
  self : MifareClassic,
  block_index : Int32,
) -> Int32 {
  let value = m_mifare_classic__block_to_sector.invoke_i32_i32(
    self.0,
    block_index,
  )
  value
}

///|
let m_mifare_classic__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#close()>
pub fn MifareClassic::close(
  self : MifareClassic,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"connect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#connect()>
pub fn MifareClassic::connect(
  self : MifareClassic,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__connect.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__decrement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"decrement", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#decrement(int,%20int)>
pub fn MifareClassic::decrement(
  self : MifareClassic,
  block_index : Int32,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__decrement.invoke_void_i32_i32(self.0, block_index, value)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"get", b"(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#get(android.nfc.Tag)>
pub fn[T : @AndroidNfc.IsTag] MifareClassic::get(tag : T) -> MifareClassic? {
  let value = m_mifare_classic__get.invoke_static_obj_obj(
    tag.as_tag().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MifareClassic::from_jobject(obj))
  }
}

///|
let m_mifare_classic__get_block_count_in_sector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getBlockCountInSector", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getBlockCountInSector(int)>
pub fn MifareClassic::get_block_count_in_sector(
  self : MifareClassic,
  sector_index : Int32,
) -> Int32 {
  let value = m_mifare_classic__get_block_count_in_sector.invoke_i32_i32(
    self.0,
    sector_index,
  )
  value
}

///|
let m_mifare_classic__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getType()>
pub fn MifareClassic::get_type(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"increment", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#increment(int,%20int)>
pub fn MifareClassic::increment(
  self : MifareClassic,
  block_index : Int32,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__increment.invoke_void_i32_i32(self.0, block_index, value)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#isConnected()>
pub fn MifareClassic::is_connected(self : MifareClassic) -> Bool {
  let value = m_mifare_classic__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_mifare_classic__max_transceive_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getMaxTransceiveLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getMaxTransceiveLength()>
pub fn MifareClassic::max_transceive_length(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__max_transceive_length.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__read_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"readBlock", b"(I)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#readBlock(int)>
pub fn MifareClassic::read_block(
  self : MifareClassic,
  block_index : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_mifare_classic__read_block.invoke_obj_i32(self.0, block_index)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_mifare_classic__restore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"restore", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#restore(int)>
pub fn MifareClassic::restore(
  self : MifareClassic,
  block_index : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__restore.invoke_void_i32(self.0, block_index)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__sector_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getSectorCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getSectorCount()>
pub fn MifareClassic::sector_count(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__sector_count.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__sector_to_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"sectorToBlock", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#sectorToBlock(int)>
pub fn MifareClassic::sector_to_block(
  self : MifareClassic,
  sector_index : Int32,
) -> Int32 {
  let value = m_mifare_classic__sector_to_block.invoke_i32_i32(
    self.0,
    sector_index,
  )
  value
}

///|
let m_mifare_classic__set_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"setTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#setTimeout(int)>
pub fn MifareClassic::set_timeout(
  self : MifareClassic,
  timeout : Int32,
) -> Unit {
  m_mifare_classic__set_timeout.invoke_void_i32(self.0, timeout)
}

///|
let m_mifare_classic__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getSize()>
pub fn MifareClassic::size(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__size.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getTag", b"()Landroid/nfc/Tag;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getTag()>
pub fn MifareClassic::tag(self : MifareClassic) -> @AndroidNfc.Tag? {
  let value = m_mifare_classic__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNfc.Tag::from_jobject(obj))
  }
}

///|
let m_mifare_classic__timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"getTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#getTimeout()>
pub fn MifareClassic::timeout(self : MifareClassic) -> Int32 {
  let value = m_mifare_classic__timeout.invoke_i32_0(self.0)
  value
}

///|
let m_mifare_classic__transceive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"transceive", b"([B)[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#transceive(byte[])>
pub fn MifareClassic::transceive(
  self : MifareClassic,
  data : @JniRuntime.JByteArray,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let value = m_mifare_classic__transceive.invoke_obj_obj(
    self.0,
    data.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_mifare_classic__transfer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"transfer", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#transfer(int)>
pub fn MifareClassic::transfer(
  self : MifareClassic,
  block_index : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__transfer.invoke_void_i32(self.0, block_index)
  @JniRuntime.check_jni()
}

///|
let m_mifare_classic__write_block : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/tech/MifareClassic", b"writeBlock", b"(I[B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/tech/MifareClassic#writeBlock(int,%20byte[])>
pub fn MifareClassic::write_block(
  self : MifareClassic,
  block_index : Int32,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_mifare_classic__write_block.invoke_void_i32_obj(
    self.0,
    block_index,
    data.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MifareClassic::cast(
  obj : T,
) -> MifareClassic? {
  @JniRuntime.cast(obj.as_jobject())
}
