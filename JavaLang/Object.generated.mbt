///|
/// Class `Object` is the root of the class hierarchy.
/// Docs: <https://developer.android.com/reference/java/lang/Object>
/// java: java.lang.Object
pub struct Object(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Object with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Object with fn from_jobject(obj) {
  Object(obj)
}

///|
pub impl @JniRuntime.JavaObject for Object with fn static_class_name() {
  Some(b"java/lang/Object")
}

///|
pub impl Eq for Object with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Object with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Object with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Object with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Object with Eq::{equal, not_equal}

///|
pub extend Object with Hash::{hash_combine, hash}

///|
pub extend Object with Show::{output, to_string}

///|
pub impl @debug.Debug for Object with fn to_repr(self) {
  @debug.Repr::opaque_("Object", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Object with @debug.Debug::{to_repr}

///|
pub(open) trait IsObject {
  fn as_object(Self) -> Object
}

///|
pub impl IsObject for Object with fn as_object(self) {
  self
}

///|
pub extend Object with IsObject::{as_object}

///|
let m_object__class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"getClass", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the runtime class of this `Object`.
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/lang/Object#getClass()>
pub fn Object::class(self : Object) -> Class[@JniRuntime.JObject] {
  let value = m_object__class.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
let m_object__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Creates and returns a copy of this object.
/// Docs: <https://developer.android.com/reference/java/lang/Object#clone()>
pub fn Object::clone(self : Object) -> Object raise @JniRuntime.JniError {
  let value = m_object__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Object::from_jobject(obj)
  }
}

///|
let m_object__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Indicates whether some other object is "equal to" this one.
/// Docs: <https://developer.android.com/reference/java/lang/Object#equals(java.lang.Object)>
pub fn[T : IsObject] Object::equals(self : Object, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_object__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_object__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"finalize", b"()V", false,
)

///|
/// Called by the garbage collector on an object when garbage collection determines that there are no more references to the object.
/// Docs: <https://developer.android.com/reference/java/lang/Object#finalize()>
pub fn Object::finalize(self : Object) -> Unit raise @JniRuntime.JniError {
  m_object__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code value for the object.
/// Docs: <https://developer.android.com/reference/java/lang/Object#hashCode()>
pub fn Object::hash_code(self : Object) -> Int32 {
  let value = m_object__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"<init>", b"()V", false,
)

///|
/// Constructs a new object.
/// Docs: <https://developer.android.com/reference/java/lang/Object#Object()>
pub fn Object::new() -> Object {
  let made = m_object__new.invoke_new_0()
  match made {
    Some(obj) => Object::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Object::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object__notify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"notify", b"()V", false,
)

///|
/// Wakes up a single thread that is waiting on this object's monitor.
/// Docs: <https://developer.android.com/reference/java/lang/Object#notify()>
pub fn Object::notify(self : Object) -> Unit {
  m_object__notify.invoke_void_0(self.0)
}

///|
let m_object__notify_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"notifyAll", b"()V", false,
)

///|
/// Wakes up all threads that are waiting on this object's monitor.
/// Docs: <https://developer.android.com/reference/java/lang/Object#notifyAll()>
pub fn Object::notify_all(self : Object) -> Unit {
  m_object__notify_all.invoke_void_0(self.0)
}

///|
let m_object__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the object.
/// Docs: <https://developer.android.com/reference/java/lang/Object#toString()>
pub fn Object::to_string_(self : Object) -> String {
  let value = m_object__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_object__wait : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"wait", b"()V", false,
)

///|
/// Causes the current thread to wait until it is awakened, typically by being notified or interrupted.
/// Docs: <https://developer.android.com/reference/java/lang/Object#wait()>
pub fn Object::wait(self : Object) -> Unit raise @JniRuntime.JniError {
  m_object__wait.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_object__wait_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"wait", b"(J)V", false,
)

///|
/// Causes the current thread to wait until it is awakened, typically by being notified or interrupted, or until a certain amount of real time has elapsed.
/// Docs: <https://developer.android.com/reference/java/lang/Object#wait(long)>
pub fn Object::wait_long(
  self : Object,
  timeout_millis : Int64,
) -> Unit raise @JniRuntime.JniError {
  m_object__wait_long.invoke_void_i64(self.0, timeout_millis)
  @JniRuntime.check_jni()
}

///|
let m_object__wait_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Object", b"wait", b"(JI)V", false,
)

///|
/// Causes the current thread to wait until it is awakened, typically by being notified or interrupted, or until a certain amount of real time has elapsed.
/// Docs: <https://developer.android.com/reference/java/lang/Object#wait(long,%20int)>
pub fn Object::wait_long_int(
  self : Object,
  timeout_millis : Int64,
  nanos : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_object__wait_long_int.borrow_args(2)
  args.set_i64(0, timeout_millis)
  args.set_i32(1, nanos)
  m_object__wait_long_int.invoke_void(self.0, args)
  m_object__wait_long_int.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Object::cast(obj : T) -> Object? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.java.lang.Object`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ObjectImpl {
  fn post_message(Self, Object, String?) -> Unit raise
}

///|
fn dispatch_object_impl(
  target : &ObjectImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : Object = Object::from_jobject(obj)
  match key {
    "post_message" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      target.post_message(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_object_impl_fast(
  target : &ObjectImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : Object = Object::from_jobject(obj)
  match key {
    "post_message" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      target.post_message(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_object_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/java/lang/Object", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.java.lang.Object` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn Object::from_impl(
  target : &ObjectImpl,
) -> Object raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_object_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_object_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_object_impl_new.invoke_new(args)
  match made {
    Some(obj) => Object::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.java.lang.Object` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `Object::replace_impl_factory` to swap it.
pub fn Object::register_impl_factory(
  make : (Object) -> &ObjectImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/java/lang/Object", obj => {
    let target = make(Object::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_object_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_object_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.java.lang.Object`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn Object::replace_impl_factory(
  make : (Object) -> &ObjectImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/java/lang/Object", obj => {
    let target = make(Object::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_object_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_object_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// `mbt.sub.java.lang.Object`, for `Class` arguments and manifests.
pub fn Object::impl_class_name() -> String {
  "mbt.sub.java.lang.Object"
}
