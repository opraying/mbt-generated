///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer>
/// java: androidx.work.Tracer
pub struct Tracer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Tracer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Tracer with fn from_jobject(obj) {
  Tracer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Tracer with fn static_class_name() {
  Some(b"androidx/work/Tracer")
}

///|
pub impl Eq for Tracer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Tracer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Tracer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Tracer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Tracer with Eq::{equal, not_equal}

///|
pub extend Tracer with Hash::{hash_combine, hash}

///|
pub extend Tracer with Show::{output, to_string}

///|
pub impl @debug.Debug for Tracer with fn to_repr(self) {
  @debug.Repr::opaque_("Tracer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Tracer with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracer {
  fn as_tracer(Self) -> Tracer
}

///|
pub impl IsTracer for Tracer with fn as_tracer(self) {
  self
}

///|
pub extend Tracer with IsTracer::{as_tracer}

///|
pub impl @JavaLang.IsObject for Tracer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Tracer with @JavaLang.IsObject::{as_object}

///|
let m_tracer__begin_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Tracer", b"beginAsyncSection", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer#beginAsyncSection(java.lang.String,%20int)>
pub fn Tracer::begin_async_section(
  self : Tracer,
  methodName : String,
  cookie : Int32,
) -> Unit {
  let args = m_tracer__begin_async_section.borrow_args(2)
  args.set_string(0, methodName)
  args.set_i32(1, cookie)
  m_tracer__begin_async_section.invoke_void(self.0, args)
  args.drop_locals()
  m_tracer__begin_async_section.release_args()
}

///|
let m_tracer__begin_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Tracer", b"beginSection", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer#beginSection(java.lang.String)>
pub fn Tracer::begin_section(self : Tracer, section_name : String) -> Unit {
  let args = m_tracer__begin_section.borrow_args(1)
  args.set_string(0, section_name)
  m_tracer__begin_section.invoke_void(self.0, args)
  args.drop_locals()
  m_tracer__begin_section.release_args()
}

///|
let m_tracer__end_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Tracer", b"endAsyncSection", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer#endAsyncSection(java.lang.String,%20int)>
pub fn Tracer::end_async_section(
  self : Tracer,
  methodName : String,
  cookie : Int32,
) -> Unit {
  let args = m_tracer__end_async_section.borrow_args(2)
  args.set_string(0, methodName)
  args.set_i32(1, cookie)
  m_tracer__end_async_section.invoke_void(self.0, args)
  args.drop_locals()
  m_tracer__end_async_section.release_args()
}

///|
let m_tracer__end_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Tracer", b"endSection", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer#endSection()>
pub fn Tracer::end_section(self : Tracer) -> Unit {
  m_tracer__end_section.invoke_void_0(self.0)
}

///|
let m_tracer__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Tracer", b"isEnabled", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Tracer#isEnabled()>
pub fn Tracer::is_enabled(self : Tracer) -> Bool {
  let value = m_tracer__is_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Tracer::cast(obj : T) -> Tracer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.Tracer`.
pub fn Tracer::implement(
  is_enabled? : () -> Bool raise?,
  begin_section? : (String) -> Unit raise?,
  end_section? : () -> Unit raise?,
  begin_async_section? : (String, Int32) -> Unit raise?,
  end_async_section? : (String, Int32) -> Unit raise?,
) -> Tracer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/work/Tracer"], (
    __sig,
    __args,
  ) => {
    if __sig == "isEnabled()Z" {
      match is_enabled {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "beginSection(Ljava/lang/String;)V" &&
      __args.length() >= 1 {
      match begin_section {
        None => None
        Some(__cb) => {
          let __a0 : String = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              ""
            }
            Some(obj) => obj.as_string()
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "endSection()V" {
      match end_section {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "beginAsyncSection(Ljava/lang/String;I)V" &&
      __args.length() >= 2 {
      match begin_async_section {
        None => None
        Some(__cb) => {
          let __a0 : String = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              ""
            }
            Some(obj) => obj.as_string()
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "endAsyncSection(Ljava/lang/String;I)V" &&
      __args.length() >= 2 {
      match end_async_section {
        None => None
        Some(__cb) => {
          let __a0 : String = match __args[0] {
            None => {
              @JniRuntime.abort_null()
              ""
            }
            Some(obj) => obj.as_string()
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          __cb(__a0, __a1)
          None
        }
      }
    } else {
      None
    }
  })
  Tracer::from_jobject(__proxy)
}
