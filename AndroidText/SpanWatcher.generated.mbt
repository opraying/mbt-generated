///|
/// When an object of this type is attached to a Spannable, its methods will be called to notify it that other markup objects have been added, changed, or removed.
/// Docs: <https://developer.android.com/reference/android/text/SpanWatcher>
/// java: android.text.SpanWatcher
pub struct SpanWatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpanWatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpanWatcher with fn from_jobject(obj) {
  SpanWatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpanWatcher with fn static_class_name() {
  Some(b"android/text/SpanWatcher")
}

///|
pub impl Eq for SpanWatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpanWatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpanWatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpanWatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpanWatcher with Eq::{equal, not_equal}

///|
pub extend SpanWatcher with Hash::{hash_combine, hash}

///|
pub extend SpanWatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for SpanWatcher with fn to_repr(self) {
  @debug.Repr::opaque_("SpanWatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SpanWatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpanWatcher {
  fn as_span_watcher(Self) -> SpanWatcher
}

///|
pub impl IsSpanWatcher for SpanWatcher with fn as_span_watcher(self) {
  self
}

///|
pub extend SpanWatcher with IsSpanWatcher::{as_span_watcher}

///|
pub impl IsNoCopySpan for SpanWatcher with fn as_no_copy_span(self) {
  NoCopySpan::from_jobject(self.0)
}

///|
pub extend SpanWatcher with IsNoCopySpan::{as_no_copy_span}

///|
pub impl @JavaLang.IsObject for SpanWatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpanWatcher with @JavaLang.IsObject::{as_object}

///|
let m_span_watcher__on_span_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpanWatcher", b"onSpanAdded", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// This method is called to notify you that the specified object has been attached to the specified range of the text.
/// Docs: <https://developer.android.com/reference/android/text/SpanWatcher#onSpanAdded(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : IsSpannable, T1 : @JavaLang.IsObject] SpanWatcher::on_span_added(
  self : SpanWatcher,
  text : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_span_watcher__on_span_added.borrow_args(4)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_span_watcher__on_span_added.invoke_void(self.0, args)
  m_span_watcher__on_span_added.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_span_watcher__on_span_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpanWatcher", b"onSpanChanged", b"(Landroid/text/Spannable;Ljava/lang/Object;IIII)V",
  false,
)

///|
/// This method is called to notify you that the specified object has been relocated from the range ostart&hellip;oend to the new range nstart&hellip;nend of the text.
/// Docs: <https://developer.android.com/reference/android/text/SpanWatcher#onSpanChanged(android.text.Spannable,%20java.lang.Object,%20int,%20int,%20int,%20int)>
pub fn[T0 : IsSpannable, T1 : @JavaLang.IsObject] SpanWatcher::on_span_changed(
  self : SpanWatcher,
  text : T0,
  what : T1,
  ostart : Int32,
  oend : Int32,
  nstart : Int32,
  nend : Int32,
) -> Unit {
  let args = m_span_watcher__on_span_changed.borrow_args(6)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, ostart)
  args.set_i32(3, oend)
  args.set_i32(4, nstart)
  args.set_i32(5, nend)
  m_span_watcher__on_span_changed.invoke_void(self.0, args)
  m_span_watcher__on_span_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_span_watcher__on_span_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpanWatcher", b"onSpanRemoved", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// This method is called to notify you that the specified object has been detached from the specified range of the text.
/// Docs: <https://developer.android.com/reference/android/text/SpanWatcher#onSpanRemoved(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : IsSpannable, T1 : @JavaLang.IsObject] SpanWatcher::on_span_removed(
  self : SpanWatcher,
  text : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_span_watcher__on_span_removed.borrow_args(4)
  let held0 = text.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_span_watcher__on_span_removed.invoke_void(self.0, args)
  m_span_watcher__on_span_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] SpanWatcher::cast(obj : T) -> SpanWatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.SpanWatcher`.
pub fn SpanWatcher::implement(
  on_span_added? : (Spannable?, @JavaLang.Object?, Int32, Int32) -> Unit raise?,
  on_span_removed? : (Spannable?, @JavaLang.Object?, Int32, Int32) -> Unit raise?,
  on_span_changed? : (Spannable?, @JavaLang.Object?, Int32, Int32, Int32, Int32) -> Unit raise?,
) -> SpanWatcher raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/text/SpanWatcher"], (
    __sig,
    __args,
  ) => {
    if __sig == "onSpanAdded(Landroid/text/Spannable;Ljava/lang/Object;II)V" &&
      __args.length() >= 4 {
      match on_span_added {
        None => None
        Some(__cb) => {
          let __a0 : Spannable? = match __args[0] {
            None => None
            Some(obj) => Some(Spannable::from_jobject(obj))
          }
          let __a1 : @JavaLang.Object? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
          }
          let __a2 = @JniRuntime.unbox_int(__args[2])
          let __a3 = @JniRuntime.unbox_int(__args[3])
          __cb(__a0, __a1, __a2, __a3)
          None
        }
      }
    } else if __sig ==
      "onSpanRemoved(Landroid/text/Spannable;Ljava/lang/Object;II)V" &&
      __args.length() >= 4 {
      match on_span_removed {
        None => None
        Some(__cb) => {
          let __a0 : Spannable? = match __args[0] {
            None => None
            Some(obj) => Some(Spannable::from_jobject(obj))
          }
          let __a1 : @JavaLang.Object? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
          }
          let __a2 = @JniRuntime.unbox_int(__args[2])
          let __a3 = @JniRuntime.unbox_int(__args[3])
          __cb(__a0, __a1, __a2, __a3)
          None
        }
      }
    } else if __sig ==
      "onSpanChanged(Landroid/text/Spannable;Ljava/lang/Object;IIII)V" &&
      __args.length() >= 6 {
      match on_span_changed {
        None => None
        Some(__cb) => {
          let __a0 : Spannable? = match __args[0] {
            None => None
            Some(obj) => Some(Spannable::from_jobject(obj))
          }
          let __a1 : @JavaLang.Object? = match __args[1] {
            None => None
            Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
          }
          let __a2 = @JniRuntime.unbox_int(__args[2])
          let __a3 = @JniRuntime.unbox_int(__args[3])
          let __a4 = @JniRuntime.unbox_int(__args[4])
          let __a5 = @JniRuntime.unbox_int(__args[5])
          __cb(__a0, __a1, __a2, __a3, __a4, __a5)
          None
        }
      }
    } else {
      None
    }
  })
  SpanWatcher::from_jobject(__proxy)
}
