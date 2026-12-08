///|
/// Holds a path from a document to a particular document under it.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path>
/// java: android.provider.DocumentsContract$Path
pub struct DocumentsContract_Path(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Path with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Path with fn from_jobject(
  obj,
) {
  DocumentsContract_Path(obj)
}

///|
pub impl @JniRuntime.JavaObject for DocumentsContract_Path with fn static_class_name() {
  Some(b"android/provider/DocumentsContract$Path")
}

///|
pub impl Eq for DocumentsContract_Path with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DocumentsContract_Path with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DocumentsContract_Path with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DocumentsContract_Path with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DocumentsContract_Path with Eq::{equal, not_equal}

///|
pub extend DocumentsContract_Path with Hash::{hash_combine, hash}

///|
pub extend DocumentsContract_Path with Show::{output, to_string}

///|
pub impl @debug.Debug for DocumentsContract_Path with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DocumentsContract_Path",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DocumentsContract_Path with @debug.Debug::{to_repr}

///|
pub(open) trait IsDocumentsContract_Path {
  fn as_documents_contract_path(Self) -> DocumentsContract_Path
}

///|
pub impl IsDocumentsContract_Path for DocumentsContract_Path with fn as_documents_contract_path(
  self,
) {
  self
}

///|
pub extend DocumentsContract_Path with IsDocumentsContract_Path::{
  as_documents_contract_path,
}

///|
pub impl @AndroidOs.IsParcelable for DocumentsContract_Path with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DocumentsContract_Path with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DocumentsContract_Path with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DocumentsContract_Path with @JavaLang.IsObject::{as_object}

///|
let f_documents_contract_path__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/DocumentsContract$Path", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/provider/DocumentsContract$Path;>;
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#CREATOR>
pub fn DocumentsContract_Path::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_documents_contract_path__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_documents_contract_path__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#describeContents()>
pub fn DocumentsContract_Path::describe_contents(
  self : DocumentsContract_Path,
) -> Int32 {
  let value = m_documents_contract_path__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_documents_contract_path__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DocumentsContract_Path::equals(
  self : DocumentsContract_Path,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_documents_contract_path__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_documents_contract_path__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#hashCode()>
pub fn DocumentsContract_Path::hash_code(
  self : DocumentsContract_Path,
) -> Int32 {
  let value = m_documents_contract_path__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_documents_contract_path__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"<init>", b"(Ljava/lang/String;Ljava/util/List;)V",
  false,
)

///|
/// Creates a Path.
/// signature: (Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#Path(java.lang.String,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] DocumentsContract_Path::new(
  root_id : String?,
  path : T,
) -> DocumentsContract_Path {
  let args = m_documents_contract_path__new.borrow_args(2)
  args.set_string_opt(0, root_id)
  let held1 = path.as_list().as_jobject()
  args.set_obj(1, held1)
  let made = m_documents_contract_path__new.invoke_new(args)
  args.drop_locals()
  m_documents_contract_path__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DocumentsContract_Path::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DocumentsContract_Path::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_documents_contract_path__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"getPath", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the path. The path is trimmed to the top of tree if calling package doesn't have permission to access those documents.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#getPath()>
pub fn DocumentsContract_Path::path(
  self : DocumentsContract_Path,
) -> @JavaUtil.List[@JavaLang.JString]? {
  let value = m_documents_contract_path__path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_documents_contract_path__root_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"getRootId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the root id or null if the calling package doesn't have permission to access root information.
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#getRootId()>
pub fn DocumentsContract_Path::root_id(
  self : DocumentsContract_Path,
) -> String? {
  let value = m_documents_contract_path__root_id.invoke_string_0(self.0)
  value
}

///|
let m_documents_contract_path__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#toString()>
pub fn DocumentsContract_Path::to_string_(
  self : DocumentsContract_Path,
) -> String? {
  let value = m_documents_contract_path__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_documents_contract_path__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/DocumentsContract$Path", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/DocumentsContract.Path#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DocumentsContract_Path::write_to_parcel(
  self : DocumentsContract_Path,
  dest : T,
  flags : Int32,
) -> Unit {
  m_documents_contract_path__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DocumentsContract_Path::cast(
  obj : T,
) -> DocumentsContract_Path? {
  @JniRuntime.cast(obj.as_jobject())
}
