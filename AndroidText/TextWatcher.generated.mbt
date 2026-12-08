///|
/// When an object of this type is attached to an Editable, its methods will be called when the text is changed.
/// Docs: <https://developer.android.com/reference/android/text/TextWatcher>
/// java: android.text.TextWatcher
pub struct TextWatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextWatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextWatcher with fn from_jobject(obj) {
  TextWatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextWatcher with fn static_class_name() {
  Some(b"android/text/TextWatcher")
}

///|
pub impl Eq for TextWatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextWatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextWatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextWatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextWatcher with Eq::{equal, not_equal}

///|
pub extend TextWatcher with Hash::{hash_combine, hash}

///|
pub extend TextWatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for TextWatcher with fn to_repr(self) {
  @debug.Repr::opaque_("TextWatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TextWatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextWatcher {
  fn as_text_watcher(Self) -> TextWatcher
}

///|
pub impl IsTextWatcher for TextWatcher with fn as_text_watcher(self) {
  self
}

///|
pub extend TextWatcher with IsTextWatcher::{as_text_watcher}

///|
pub impl IsNoCopySpan for TextWatcher with fn as_no_copy_span(self) {
  NoCopySpan::from_jobject(self.0)
}

///|
pub extend TextWatcher with IsNoCopySpan::{as_no_copy_span}

///|
pub impl @JavaLang.IsObject for TextWatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextWatcher with @JavaLang.IsObject::{as_object}

///|
let m_text_watcher__after_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextWatcher", b"afterTextChanged", b"(Landroid/text/Editable;)V",
  false,
)

///|
/// This method is called to notify you that, somewhere within s, the text has been changed.
/// Docs: <https://developer.android.com/reference/android/text/TextWatcher#afterTextChanged(android.text.Editable)>
pub fn[T : IsEditable] TextWatcher::after_text_changed(
  self : TextWatcher,
  s : T,
) -> Unit {
  m_text_watcher__after_text_changed.invoke_void_obj(
    self.0,
    s.as_editable().as_jobject(),
  )
}

///|
let m_text_watcher__before_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextWatcher", b"beforeTextChanged", b"(Ljava/lang/CharSequence;III)V",
  false,
)

///|
/// This method is called to notify you that, within s, the count characters beginning at start are about to be replaced by new text with length after.
/// Docs: <https://developer.android.com/reference/android/text/TextWatcher#beforeTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextWatcher::before_text_changed(
  self : TextWatcher,
  s : T,
  start : Int32,
  count : Int32,
  after : Int32,
) -> Unit {
  let args = m_text_watcher__before_text_changed.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  args.set_i32(3, after)
  m_text_watcher__before_text_changed.invoke_void(self.0, args)
  m_text_watcher__before_text_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_watcher__on_text_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/TextWatcher", b"onTextChanged", b"(Ljava/lang/CharSequence;III)V",
  false,
)

///|
/// This method is called to notify you that, within s, the count characters beginning at start have just replaced old text that had length before.
/// Docs: <https://developer.android.com/reference/android/text/TextWatcher#onTextChanged(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] TextWatcher::on_text_changed(
  self : TextWatcher,
  s : T,
  start : Int32,
  before : Int32,
  count : Int32,
) -> Unit {
  let args = m_text_watcher__on_text_changed.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, before)
  args.set_i32(3, count)
  m_text_watcher__on_text_changed.invoke_void(self.0, args)
  m_text_watcher__on_text_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TextWatcher::cast(obj : T) -> TextWatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.TextWatcher`.
pub fn TextWatcher::implement(
  before_text_changed? : (@JavaLang.CharSequence?, Int32, Int32, Int32) -> Unit raise?,
  on_text_changed? : (@JavaLang.CharSequence?, Int32, Int32, Int32) -> Unit raise?,
  after_text_changed? : (Editable?) -> Unit raise?,
) -> TextWatcher raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/TextWatcher"], (
    __sig,
    __args,
  ) => {
    if __sig == "beforeTextChanged(Ljava/lang/CharSequence;III)V" &&
      __args.length() >= 4 {
      match before_text_changed {
        None => None
        Some(__cb) => {
          let __a0 : @JavaLang.CharSequence? = match __args[0] {
            None => None
            Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 = @JniRuntime.unbox_int(__args[2])
          let __a3 = @JniRuntime.unbox_int(__args[3])
          __cb(__a0, __a1, __a2, __a3)
          None
        }
      }
    } else if __sig == "onTextChanged(Ljava/lang/CharSequence;III)V" &&
      __args.length() >= 4 {
      match on_text_changed {
        None => None
        Some(__cb) => {
          let __a0 : @JavaLang.CharSequence? = match __args[0] {
            None => None
            Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
          }
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 = @JniRuntime.unbox_int(__args[2])
          let __a3 = @JniRuntime.unbox_int(__args[3])
          __cb(__a0, __a1, __a2, __a3)
          None
        }
      }
    } else if __sig == "afterTextChanged(Landroid/text/Editable;)V" &&
      __args.length() >= 1 {
      match after_text_changed {
        None => None
        Some(__cb) => {
          let __a0 : Editable? = match __args[0] {
            None => None
            Some(obj) => Some(Editable::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  TextWatcher::from_jobject(__proxy)
}

///|
/// MoonBit side of `mbt.sub.android.text.TextWatcher`, a generated Java class implementing this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait TextWatcherImpl {
  fn before_text_changed(
    Self,
    TextWatcher,
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Int32,
  ) -> Unit raise
  fn on_text_changed(
    Self,
    TextWatcher,
    @JavaLang.CharSequence?,
    Int32,
    Int32,
    Int32,
  ) -> Unit raise
  fn after_text_changed(Self, TextWatcher, Editable?) -> Unit raise
}

///|
fn dispatch_text_watcher_impl(
  target : &TextWatcherImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : TextWatcher = TextWatcher::from_jobject(obj)
  match key {
    "before_text_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      target.before_text_changed(host, a0, a1, a2, a3)
      None
    }
    "on_text_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      let a3 = @JniRuntime.unbox_int(args[4])
      target.on_text_changed(host, a0, a1, a2, a3)
      None
    }
    "after_text_changed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(Editable::from_jobject(obj))
      }
      target.after_text_changed(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_text_watcher_impl_fast(
  target : &TextWatcherImpl,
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
  let host : TextWatcher = TextWatcher::from_jobject(obj)
  match key {
    "after_text_changed" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(Editable::from_jobject(obj))
      }
      target.after_text_changed(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_text_watcher_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/text/TextWatcher", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.text.TextWatcher` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn TextWatcher::from_impl(
  target : &TextWatcherImpl,
) -> TextWatcher raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_text_watcher_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_text_watcher_impl_fast(
        target, obj, key, obj0, a0, a1, a2, a3, a4,
      )
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_text_watcher_impl_new.invoke_new(args)
  match made {
    Some(obj) => TextWatcher::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.text.TextWatcher` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `TextWatcher::replace_impl_factory` to swap it.
pub fn TextWatcher::register_impl_factory(
  make : (TextWatcher) -> &TextWatcherImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/android/text/TextWatcher", obj => {
    let target = make(TextWatcher::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_text_watcher_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_text_watcher_impl_fast(
          target, stub, key, obj0, a0, a1, a2, a3, a4,
        )
      },
    )
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.android.text.TextWatcher`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn TextWatcher::replace_impl_factory(
  make : (TextWatcher) -> &TextWatcherImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/text/TextWatcher", obj => {
    let target = make(TextWatcher::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_text_watcher_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_text_watcher_impl_fast(
          target, stub, key, obj0, a0, a1, a2, a3, a4,
        )
      },
    )
  })
}

///|
/// `mbt.sub.android.text.TextWatcher`, for `Class` arguments and manifests.
pub fn TextWatcher::impl_class_name() -> String {
  "mbt.sub.android.text.TextWatcher"
}
