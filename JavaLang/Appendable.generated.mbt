///|
/// An object to which `char` sequences and values can be appended.
/// Docs: <https://developer.android.com/reference/java/lang/Appendable>
/// java: java.lang.Appendable
pub struct Appendable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Appendable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Appendable with fn from_jobject(obj) {
  Appendable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Appendable with fn static_class_name() {
  Some(b"java/lang/Appendable")
}

///|
pub impl Eq for Appendable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Appendable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Appendable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Appendable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Appendable with Eq::{equal, not_equal}

///|
pub extend Appendable with Hash::{hash_combine, hash}

///|
pub extend Appendable with Show::{output, to_string}

///|
pub impl @debug.Debug for Appendable with fn to_repr(self) {
  @debug.Repr::opaque_("Appendable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Appendable with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppendable {
  fn as_appendable(Self) -> Appendable
}

///|
pub impl IsAppendable for Appendable with fn as_appendable(self) {
  self
}

///|
pub extend Appendable with IsAppendable::{as_appendable}

///|
pub impl IsObject for Appendable with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Appendable with IsObject::{as_object}

///|
let m_appendable__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Appendable", b"append", b"(Ljava/lang/CharSequence;)Ljava/lang/Appendable;",
  false,
)

///|
/// Appends the specified character sequence to this `Appendable`.
/// Docs: <https://developer.android.com/reference/java/lang/Appendable#append(java.lang.CharSequence)>
pub fn[T : ToCharSequence] Appendable::append(
  self : Appendable,
  csq : T,
) -> Appendable raise @JniRuntime.JniError {
  let value = m_appendable__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Appendable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Appendable::from_jobject(obj)
  }
}

///|
let m_appendable__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Appendable", b"append", b"(C)Ljava/lang/Appendable;", false,
)

///|
/// Appends the specified character to this `Appendable`.
/// Docs: <https://developer.android.com/reference/java/lang/Appendable#append(char)>
pub fn Appendable::append_char(
  self : Appendable,
  c : UInt16,
) -> Appendable raise @JniRuntime.JniError {
  let args = m_appendable__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_appendable__append_char.invoke_obj(self.0, args)
  m_appendable__append_char.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Appendable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Appendable::from_jobject(obj)
  }
}

///|
let m_appendable__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Appendable", b"append", b"(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;",
  false,
)

///|
/// Appends a subsequence of the specified character sequence to this `Appendable`.
/// Docs: <https://developer.android.com/reference/java/lang/Appendable#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] Appendable::append_int_int(
  self : Appendable,
  csq : T,
  start : Int32,
  end : Int32,
) -> Appendable raise @JniRuntime.JniError {
  let args = m_appendable__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_appendable__append_int_int.invoke_obj(self.0, args)
  m_appendable__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Appendable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Appendable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Appendable::cast(obj : T) -> Appendable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Appendable`.
pub fn Appendable::implement(
  append~ : (CharSequence?) -> Appendable raise?,
  append_int_int~ : (CharSequence?, Int32, Int32) -> Appendable raise?,
  append_char~ : (UInt16) -> Appendable raise?,
) -> Appendable raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Appendable"], (
    __sig,
    __args,
  ) => {
    if __sig == "append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;" &&
      __args.length() >= 1 {
      let __a0 : CharSequence? = match __args[0] {
        None => None
        Some(obj) => Some(CharSequence::from_jobject(obj))
      }
      Some(append(__a0).as_jobject())
    } else if __sig ==
      "append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;" &&
      __args.length() >= 3 {
      let __a0 : CharSequence? = match __args[0] {
        None => None
        Some(obj) => Some(CharSequence::from_jobject(obj))
      }
      let __a1 = @JniRuntime.unbox_int(__args[1])
      let __a2 = @JniRuntime.unbox_int(__args[2])
      Some(append_int_int(__a0, __a1, __a2).as_jobject())
    } else if __sig == "append(C)Ljava/lang/Appendable;" && __args.length() >= 1 {
      let __a0 = @JniRuntime.unbox_char(__args[0])
      Some(append_char(__a0).as_jobject())
    } else {
      None
    }
  })
  Appendable::from_jobject(__proxy)
}
