///|
/// Docs: <https://developer.android.com/reference/java/io/Externalizable>
/// java: java.io.Externalizable
pub struct Externalizable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Externalizable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Externalizable with fn from_jobject(obj) {
  Externalizable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Externalizable with fn static_class_name() {
  Some(b"java/io/Externalizable")
}

///|
pub impl Eq for Externalizable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Externalizable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Externalizable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Externalizable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Externalizable with Eq::{equal, not_equal}

///|
pub extend Externalizable with Hash::{hash_combine, hash}

///|
pub extend Externalizable with Show::{output, to_string}

///|
pub impl @debug.Debug for Externalizable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Externalizable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Externalizable with @debug.Debug::{to_repr}

///|
pub(open) trait IsExternalizable {
  fn as_externalizable(Self) -> Externalizable
}

///|
pub impl IsExternalizable for Externalizable with fn as_externalizable(self) {
  self
}

///|
pub extend Externalizable with IsExternalizable::{as_externalizable}

///|
pub impl IsSerializable for Externalizable with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend Externalizable with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Externalizable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Externalizable with @JavaLang.IsObject::{as_object}

///|
let m_externalizable__read_external : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Externalizable", b"readExternal", b"(Ljava/io/ObjectInput;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Externalizable#readExternal(java.io.ObjectInput)>
pub fn[T : IsObjectInput] Externalizable::read_external(
  self : Externalizable,
  in_ : T,
) -> Unit raise @JniRuntime.JniError {
  m_externalizable__read_external.invoke_void_obj(
    self.0,
    in_.as_object_input().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_externalizable__write_external : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Externalizable", b"writeExternal", b"(Ljava/io/ObjectOutput;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Externalizable#writeExternal(java.io.ObjectOutput)>
pub fn[T : IsObjectOutput] Externalizable::write_external(
  self : Externalizable,
  out : T,
) -> Unit raise @JniRuntime.JniError {
  m_externalizable__write_external.invoke_void_obj(
    self.0,
    out.as_object_output().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Externalizable::cast(
  obj : T,
) -> Externalizable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.io.Externalizable`.
pub fn Externalizable::implement(
  write_external? : (ObjectOutput?) -> Unit raise?,
  read_external? : (ObjectInput?) -> Unit raise?,
) -> Externalizable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/io/Externalizable"], (
    __sig,
    __args,
  ) => {
    if __sig == "writeExternal(Ljava/io/ObjectOutput;)V" && __args.length() >= 1 {
      match write_external {
        None => None
        Some(__cb) => {
          let __a0 : ObjectOutput? = match __args[0] {
            None => None
            Some(obj) => Some(ObjectOutput::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "readExternal(Ljava/io/ObjectInput;)V" &&
      __args.length() >= 1 {
      match read_external {
        None => None
        Some(__cb) => {
          let __a0 : ObjectInput? = match __args[0] {
            None => None
            Some(obj) => Some(ObjectInput::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  Externalizable::from_jobject(__proxy)
}
