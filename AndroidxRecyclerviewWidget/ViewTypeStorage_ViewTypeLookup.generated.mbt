///|
/// Api given to `NestedAdapterWrapper`s.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.ViewTypeLookup>
/// java: androidx.recyclerview.widget.ViewTypeStorage$ViewTypeLookup
pub struct ViewTypeStorage_ViewTypeLookup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_ViewTypeLookup with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_ViewTypeLookup with fn from_jobject(
  obj,
) {
  ViewTypeStorage_ViewTypeLookup(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTypeStorage_ViewTypeLookup with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ViewTypeStorage$ViewTypeLookup")
}

///|
pub impl Eq for ViewTypeStorage_ViewTypeLookup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTypeStorage_ViewTypeLookup with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTypeStorage_ViewTypeLookup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTypeStorage_ViewTypeLookup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTypeStorage_ViewTypeLookup with Eq::{equal, not_equal}

///|
pub extend ViewTypeStorage_ViewTypeLookup with Hash::{hash_combine, hash}

///|
pub extend ViewTypeStorage_ViewTypeLookup with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTypeStorage_ViewTypeLookup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTypeStorage_ViewTypeLookup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTypeStorage_ViewTypeLookup with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTypeStorage_ViewTypeLookup {
  fn as_view_type_storage_view_type_lookup(Self) -> ViewTypeStorage_ViewTypeLookup
}

///|
pub impl IsViewTypeStorage_ViewTypeLookup for ViewTypeStorage_ViewTypeLookup with fn as_view_type_storage_view_type_lookup(
  self,
) {
  self
}

///|
pub extend ViewTypeStorage_ViewTypeLookup with IsViewTypeStorage_ViewTypeLookup::{
  as_view_type_storage_view_type_lookup,
}

///|
pub impl @JavaLang.IsObject for ViewTypeStorage_ViewTypeLookup with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTypeStorage_ViewTypeLookup with @JavaLang.IsObject::{as_object}

///|
let m_view_type_storage_view_type_lookup__dispose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ViewTypeStorage$ViewTypeLookup", b"dispose", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.ViewTypeLookup#dispose()>
pub fn ViewTypeStorage_ViewTypeLookup::dispose(
  self : ViewTypeStorage_ViewTypeLookup,
) -> Unit {
  m_view_type_storage_view_type_lookup__dispose.invoke_void_0(self.0)
}

///|
let m_view_type_storage_view_type_lookup__global_to_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ViewTypeStorage$ViewTypeLookup", b"globalToLocal",
  b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.ViewTypeLookup#globalToLocal(int)>
pub fn ViewTypeStorage_ViewTypeLookup::global_to_local(
  self : ViewTypeStorage_ViewTypeLookup,
  global_type : Int32,
) -> Int32 {
  let value = m_view_type_storage_view_type_lookup__global_to_local.invoke_i32_i32(
    self.0,
    global_type,
  )
  value
}

///|
let m_view_type_storage_view_type_lookup__local_to_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ViewTypeStorage$ViewTypeLookup", b"localToGlobal",
  b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ViewTypeStorage.ViewTypeLookup#localToGlobal(int)>
pub fn ViewTypeStorage_ViewTypeLookup::local_to_global(
  self : ViewTypeStorage_ViewTypeLookup,
  local_type : Int32,
) -> Int32 {
  let value = m_view_type_storage_view_type_lookup__local_to_global.invoke_i32_i32(
    self.0,
    local_type,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTypeStorage_ViewTypeLookup::cast(
  obj : T,
) -> ViewTypeStorage_ViewTypeLookup? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.ViewTypeStorage$ViewTypeLookup`.
pub fn ViewTypeStorage_ViewTypeLookup::implement(
  local_to_global? : (Int32) -> Int32 raise?,
  global_to_local? : (Int32) -> Int32 raise?,
  dispose? : () -> Unit raise?,
) -> ViewTypeStorage_ViewTypeLookup raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/ViewTypeStorage$ViewTypeLookup"],
    (__sig, __args) => {
      if __sig == "localToGlobal(I)I" && __args.length() >= 1 {
        match local_to_global {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig == "globalToLocal(I)I" && __args.length() >= 1 {
        match global_to_local {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig == "dispose()V" {
        match dispose {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  ViewTypeStorage_ViewTypeLookup::from_jobject(__proxy)
}
