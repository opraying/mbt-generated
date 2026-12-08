///|
/// Implement this interface if you want to create an animated drawable that extends `android.graphics.drawable.Drawable Drawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback>
/// java: android.graphics.drawable.Drawable$Callback
pub struct Drawable_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Drawable_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Drawable_Callback with fn from_jobject(obj) {
  Drawable_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Drawable_Callback with fn static_class_name() {
  Some(b"android/graphics/drawable/Drawable$Callback")
}

///|
pub impl Eq for Drawable_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Drawable_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Drawable_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Drawable_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Drawable_Callback with Eq::{equal, not_equal}

///|
pub extend Drawable_Callback with Hash::{hash_combine, hash}

///|
pub extend Drawable_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for Drawable_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Drawable_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Drawable_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawable_Callback {
  fn as_drawable_callback(Self) -> Drawable_Callback
}

///|
pub impl IsDrawable_Callback for Drawable_Callback with fn as_drawable_callback(
  self,
) {
  self
}

///|
pub extend Drawable_Callback with IsDrawable_Callback::{as_drawable_callback}

///|
pub impl @JavaLang.IsObject for Drawable_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Drawable_Callback with @JavaLang.IsObject::{as_object}

///|
let m_drawable_callback__invalidate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$Callback", b"invalidateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Called when the drawable needs to be redrawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] Drawable_Callback::invalidate_drawable(
  self : Drawable_Callback,
  who : T,
) -> Unit {
  m_drawable_callback__invalidate_drawable.invoke_void_obj(
    self.0,
    who.as_drawable().as_jobject(),
  )
}

///|
let m_drawable_callback__schedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$Callback", b"scheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V",
  false,
)

///|
/// A Drawable can call this to schedule the next frame of its animation.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] Drawable_Callback::schedule_drawable(
  self : Drawable_Callback,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  let args = m_drawable_callback__schedule_drawable.borrow_args(3)
  let held0 = who.as_drawable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_runnable().as_jobject()
  args.set_obj(1, held1)
  args.set_i64(2, when)
  m_drawable_callback__schedule_drawable.invoke_void(self.0, args)
  m_drawable_callback__schedule_drawable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_drawable_callback__unschedule_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Drawable$Callback", b"unscheduleDrawable", b"(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V",
  false,
)

///|
/// A Drawable can call this to unschedule an action previously scheduled with `#scheduleDrawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Drawable.Callback#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : IsDrawable, T1 : @JavaLang.IsRunnable] Drawable_Callback::unschedule_drawable(
  self : Drawable_Callback,
  who : T0,
  what : T1,
) -> Unit {
  m_drawable_callback__unschedule_drawable.invoke_void_obj_obj(
    self.0,
    who.as_drawable().as_jobject(),
    what.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Drawable_Callback::cast(
  obj : T,
) -> Drawable_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.drawable.Drawable$Callback`.
pub fn Drawable_Callback::implement(
  invalidate_drawable? : (Drawable) -> Unit raise?,
  schedule_drawable? : (Drawable, @JavaLang.Runnable, Int64) -> Unit raise?,
  unschedule_drawable? : (Drawable, @JavaLang.Runnable) -> Unit raise?,
) -> Drawable_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/drawable/Drawable$Callback"],
    (__sig, __args) => {
      if __sig == "invalidateDrawable(Landroid/graphics/drawable/Drawable;)V" &&
        __args.length() >= 1 {
        match invalidate_drawable {
          None => None
          Some(__cb) => {
            let __a0 : Drawable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Drawable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Drawable::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V" &&
        __args.length() >= 3 {
        match schedule_drawable {
          None => None
          Some(__cb) => {
            let __a0 : Drawable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Drawable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Drawable::from_jobject(obj)
            }
            let __a1 : @JavaLang.Runnable = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaLang.Runnable::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_long(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V" &&
        __args.length() >= 2 {
        match unschedule_drawable {
          None => None
          Some(__cb) => {
            let __a0 : Drawable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Drawable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Drawable::from_jobject(obj)
            }
            let __a1 : @JavaLang.Runnable = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaLang.Runnable::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  Drawable_Callback::from_jobject(__proxy)
}
