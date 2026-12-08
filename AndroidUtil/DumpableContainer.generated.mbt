///|
/// Represents a container that manages `Dumpable dumpables`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/DumpableContainer>
/// java: android.util.DumpableContainer
pub struct DumpableContainer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DumpableContainer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DumpableContainer with fn from_jobject(obj) {
  DumpableContainer(obj)
}

///|
pub impl @JniRuntime.JavaObject for DumpableContainer with fn static_class_name() {
  Some(b"android/util/DumpableContainer")
}

///|
pub impl Eq for DumpableContainer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DumpableContainer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DumpableContainer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DumpableContainer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DumpableContainer with Eq::{equal, not_equal}

///|
pub extend DumpableContainer with Hash::{hash_combine, hash}

///|
pub extend DumpableContainer with Show::{output, to_string}

///|
pub impl @debug.Debug for DumpableContainer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DumpableContainer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DumpableContainer with @debug.Debug::{to_repr}

///|
pub(open) trait IsDumpableContainer {
  fn as_dumpable_container(Self) -> DumpableContainer
}

///|
pub impl IsDumpableContainer for DumpableContainer with fn as_dumpable_container(
  self,
) {
  self
}

///|
pub extend DumpableContainer with IsDumpableContainer::{as_dumpable_container}

///|
pub impl @JavaLang.IsObject for DumpableContainer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DumpableContainer with @JavaLang.IsObject::{as_object}

///|
let m_dumpable_container__add_dumpable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/DumpableContainer", b"addDumpable", b"(Landroid/util/Dumpable;)Z",
  false,
)

///|
/// Adds the given `Dumpable dumpable` to the container.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/DumpableContainer#addDumpable(android.util.Dumpable)>
pub fn[T : IsDumpable] DumpableContainer::add_dumpable(
  self : DumpableContainer,
  dumpable : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dumpable_container__add_dumpable.invoke_bool_obj(
    self.0,
    dumpable.as_dumpable().as_jobject(),
  )
  value
}

///|
pub fn DumpableContainer::add_dumpable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_dumpable_container__remove_dumpable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/DumpableContainer", b"removeDumpable", b"(Landroid/util/Dumpable;)Z",
  false,
)

///|
/// Removes the given `Dumpable dumpable` from the container.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/DumpableContainer#removeDumpable(android.util.Dumpable)>
pub fn[T : IsDumpable] DumpableContainer::remove_dumpable(
  self : DumpableContainer,
  dumpable : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_dumpable_container__remove_dumpable.invoke_bool_obj(
    self.0,
    dumpable.as_dumpable().as_jobject(),
  )
  value
}

///|
pub fn DumpableContainer::remove_dumpable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] DumpableContainer::cast(
  obj : T,
) -> DumpableContainer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.util.DumpableContainer`.
pub fn DumpableContainer::implement(
  add_dumpable? : (Dumpable) -> Bool raise?,
  remove_dumpable? : (Dumpable) -> Bool raise?,
) -> DumpableContainer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/util/DumpableContainer"], (
    __sig,
    __args,
  ) => {
    if __sig == "addDumpable(Landroid/util/Dumpable;)Z" && __args.length() >= 1 {
      match add_dumpable {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 : Dumpable = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              Dumpable::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => Dumpable::from_jobject(obj)
          }
          Some(@JniRuntime.box_bool(__cb(__a0)))
        }
      }
    } else if __sig == "removeDumpable(Landroid/util/Dumpable;)Z" &&
      __args.length() >= 1 {
      match remove_dumpable {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 : Dumpable = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              Dumpable::from_jobject(@JniRuntime.null_object())
            }
            Some(obj) => Dumpable::from_jobject(obj)
          }
          Some(@JniRuntime.box_bool(__cb(__a0)))
        }
      }
    } else {
      None
    }
  })
  DumpableContainer::from_jobject(__proxy)
}
