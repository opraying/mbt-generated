///|
/// Provides access to an application's raw asset files; see `Resources` for the way most applications will want to retrieve their resource data.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager>
/// java: android.content.res.AssetManager
pub struct AssetManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetManager with fn from_jobject(obj) {
  AssetManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetManager with fn static_class_name() {
  Some(b"android/content/res/AssetManager")
}

///|
pub impl Eq for AssetManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssetManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetManager with Eq::{equal, not_equal}

///|
pub extend AssetManager with Hash::{hash_combine, hash}

///|
pub extend AssetManager with Show::{output, to_string}

///|
pub impl @debug.Debug for AssetManager with fn to_repr(self) {
  @debug.Repr::opaque_("AssetManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AssetManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssetManager {
  fn as_asset_manager(Self) -> AssetManager
}

///|
pub impl IsAssetManager for AssetManager with fn as_asset_manager(self) {
  self
}

///|
pub extend AssetManager with IsAssetManager::{as_asset_manager}

///|
pub impl @JavaLang.IsAutoCloseable for AssetManager with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AssetManager with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for AssetManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AssetManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#ACCESS_BUFFER>
pub const AssetManager_ACCESS_BUFFER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#ACCESS_RANDOM>
pub const AssetManager_ACCESS_RANDOM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#ACCESS_STREAMING>
pub const AssetManager_ACCESS_STREAMING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#ACCESS_UNKNOWN>
pub const AssetManager_ACCESS_UNKNOWN : Int32 = 0

///|
let m_asset_manager__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"close", b"()V", false,
)

///|
/// Close this asset manager.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#close()>
pub fn AssetManager::close(self : AssetManager) -> Unit {
  m_asset_manager__close.invoke_void_0(self.0)
}

///|
let m_asset_manager__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#finalize()>
pub fn AssetManager::finalize(
  self : AssetManager,
) -> Unit raise @JniRuntime.JniError {
  m_asset_manager__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_manager__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"list", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Return a String array of all the assets at the given path.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#list(java.lang.String)>
pub fn AssetManager::list(
  self : AssetManager,
  path : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  let args = m_asset_manager__list.borrow_args(1)
  args.set_string(0, path)
  let value = m_asset_manager__list.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__list.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_asset_manager__locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"getLocales", b"()[Ljava/lang/String;", false,
)

///|
/// Get the locales that this asset manager contains data for.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#getLocales()>
pub fn AssetManager::locales(
  self : AssetManager,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_asset_manager__locales.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_asset_manager__open : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"open", b"(Ljava/lang/String;)Ljava/io/InputStream;",
  false,
)

///|
/// Open an asset using ACCESS_STREAMING mode.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#open(java.lang.String)>
pub fn AssetManager::open(
  self : AssetManager,
  file_name : String,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  let args = m_asset_manager__open.borrow_args(1)
  args.set_string(0, file_name)
  let value = m_asset_manager__open.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__open.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"openFd", b"(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open an uncompressed asset by mmapping it and returning an `AssetFileDescriptor`.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#openFd(java.lang.String)>
pub fn AssetManager::open_fd(
  self : AssetManager,
  file_name : String,
) -> AssetFileDescriptor raise @JniRuntime.JniError {
  let args = m_asset_manager__open_fd.borrow_args(1)
  args.set_string(0, file_name)
  let value = m_asset_manager__open_fd.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__open_fd.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      AssetFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AssetFileDescriptor::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"open", b"(Ljava/lang/String;I)Ljava/io/InputStream;",
  false,
)

///|
/// Open an asset using an explicit access mode, returning an InputStream to read its contents.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#open(java.lang.String,%20int)>
pub fn AssetManager::open_int(
  self : AssetManager,
  file_name : String,
  access_mode : Int32,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  let args = m_asset_manager__open_int.borrow_args(2)
  args.set_string(0, file_name)
  args.set_i32(1, access_mode)
  let value = m_asset_manager__open_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__open_int.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_non_asset_fd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"openNonAssetFd", b"(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a non-asset as an asset by mmapping it and returning an `AssetFileDescriptor`.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#openNonAssetFd(java.lang.String)>
pub fn AssetManager::open_non_asset_fd(
  self : AssetManager,
  file_name : String,
) -> AssetFileDescriptor raise @JniRuntime.JniError {
  let args = m_asset_manager__open_non_asset_fd.borrow_args(1)
  args.set_string(0, file_name)
  let value = m_asset_manager__open_non_asset_fd.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__open_non_asset_fd.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      AssetFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AssetFileDescriptor::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_non_asset_fd_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"openNonAssetFd", b"(ILjava/lang/String;)Landroid/content/res/AssetFileDescriptor;",
  false,
)

///|
/// Open a non-asset as an asset by mmapping it and returning an `AssetFileDescriptor`.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#openNonAssetFd(int,%20java.lang.String)>
pub fn AssetManager::open_non_asset_fd_int_string(
  self : AssetManager,
  cookie : Int32,
  file_name : String,
) -> AssetFileDescriptor raise @JniRuntime.JniError {
  let args = m_asset_manager__open_non_asset_fd_int_string.borrow_args(2)
  args.set_i32(0, cookie)
  args.set_string(1, file_name)
  let value = m_asset_manager__open_non_asset_fd_int_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_asset_manager__open_non_asset_fd_int_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      AssetFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AssetFileDescriptor::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_xml_resource_parser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"openXmlResourceParser", b"(Ljava/lang/String;)Landroid/content/res/XmlResourceParser;",
  false,
)

///|
/// Retrieve a parser for a compiled XML file.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#openXmlResourceParser(java.lang.String)>
pub fn AssetManager::open_xml_resource_parser(
  self : AssetManager,
  file_name : String,
) -> XmlResourceParser raise @JniRuntime.JniError {
  let args = m_asset_manager__open_xml_resource_parser.borrow_args(1)
  args.set_string(0, file_name)
  let value = m_asset_manager__open_xml_resource_parser.invoke_obj(self.0, args)
  args.drop_locals()
  m_asset_manager__open_xml_resource_parser.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlResourceParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => XmlResourceParser::from_jobject(obj)
  }
}

///|
let m_asset_manager__open_xml_resource_parser_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager", b"openXmlResourceParser", b"(ILjava/lang/String;)Landroid/content/res/XmlResourceParser;",
  false,
)

///|
/// Retrieve a parser for a compiled XML file.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager#openXmlResourceParser(int,%20java.lang.String)>
pub fn AssetManager::open_xml_resource_parser_int_string(
  self : AssetManager,
  cookie : Int32,
  file_name : String,
) -> XmlResourceParser raise @JniRuntime.JniError {
  let args = m_asset_manager__open_xml_resource_parser_int_string.borrow_args(2)
  args.set_i32(0, cookie)
  args.set_string(1, file_name)
  let value = m_asset_manager__open_xml_resource_parser_int_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_asset_manager__open_xml_resource_parser_int_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      XmlResourceParser::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => XmlResourceParser::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AssetManager::cast(obj : T) -> AssetManager? {
  @JniRuntime.cast(obj.as_jobject())
}
