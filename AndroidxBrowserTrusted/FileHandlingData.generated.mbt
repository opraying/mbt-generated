///|
/// Contains data to be delivered to the launch queue via a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData>
/// java: androidx.browser.trusted.FileHandlingData
pub struct FileHandlingData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileHandlingData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileHandlingData with fn from_jobject(obj) {
  FileHandlingData(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileHandlingData with fn static_class_name() {
  Some(b"androidx/browser/trusted/FileHandlingData")
}

///|
pub impl Eq for FileHandlingData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileHandlingData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileHandlingData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileHandlingData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileHandlingData with Eq::{equal, not_equal}

///|
pub extend FileHandlingData with Hash::{hash_combine, hash}

///|
pub extend FileHandlingData with Show::{output, to_string}

///|
pub impl @debug.Debug for FileHandlingData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FileHandlingData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FileHandlingData with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileHandlingData {
  fn as_file_handling_data(Self) -> FileHandlingData
}

///|
pub impl IsFileHandlingData for FileHandlingData with fn as_file_handling_data(
  self,
) {
  self
}

///|
pub extend FileHandlingData with IsFileHandlingData::{as_file_handling_data}

///|
pub impl @JavaLang.IsObject for FileHandlingData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileHandlingData with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData#KEY_URIS>
pub const FileHandlingData_KEY_URIS : String = "androidx.browser.trusted.KEY_URIS"

///|
let f_file_handling_data__uris : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/trusted/FileHandlingData", b"uris", b"Ljava/util/List;", false,
)

///|
/// signature: Ljava/util/List<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData#uris>
pub fn FileHandlingData::get_uris(
  self : FileHandlingData,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_file_handling_data__uris.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_file_handling_data__from_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/FileHandlingData", b"fromBundle", b"(Landroid/os/Bundle;)Landroidx/browser/trusted/FileHandlingData;",
  true,
)

///|
/// Unpacks the object from a `Bundle`.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData#fromBundle(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FileHandlingData::from_bundle(
  bundle : T,
) -> FileHandlingData {
  let value = m_file_handling_data__from_bundle.invoke_static_obj_obj(
    bundle.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FileHandlingData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => FileHandlingData::from_jobject(obj)
  }
}

///|
let m_file_handling_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/FileHandlingData", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// Creates a `FileHandlingData` with the given parameters.
/// signature: (Ljava/util/List<Landroid/net/Uri;>;)V
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData#FileHandlingData(java.util.List)>
pub fn[T : @JavaUtil.IsList] FileHandlingData::new(
  uris : T,
) -> FileHandlingData {
  let made = m_file_handling_data__new.invoke_new_obj(
    uris.as_list().as_jobject(),
  )
  match made {
    Some(obj) => FileHandlingData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileHandlingData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_handling_data__to_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/FileHandlingData", b"toBundle", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Packs the object into a `Bundle`
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/FileHandlingData#toBundle()>
pub fn FileHandlingData::to_bundle(
  self : FileHandlingData,
) -> @AndroidOs.Bundle {
  let value = m_file_handling_data__to_bundle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FileHandlingData::cast(
  obj : T,
) -> FileHandlingData? {
  @JniRuntime.cast(obj.as_jobject())
}
