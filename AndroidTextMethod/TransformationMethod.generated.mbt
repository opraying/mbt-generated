///|
/// Docs: <https://developer.android.com/reference/android/text/method/TransformationMethod>
/// java: android.text.method.TransformationMethod
pub struct TransformationMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransformationMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransformationMethod with fn from_jobject(
  obj,
) {
  TransformationMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransformationMethod with fn static_class_name() {
  Some(b"android/text/method/TransformationMethod")
}

///|
pub impl Eq for TransformationMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransformationMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransformationMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransformationMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransformationMethod with Eq::{equal, not_equal}

///|
pub extend TransformationMethod with Hash::{hash_combine, hash}

///|
pub extend TransformationMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for TransformationMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransformationMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransformationMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransformationMethod {
  fn as_transformation_method(Self) -> TransformationMethod
}

///|
pub impl IsTransformationMethod for TransformationMethod with fn as_transformation_method(
  self,
) {
  self
}

///|
pub extend TransformationMethod with IsTransformationMethod::{
  as_transformation_method,
}

///|
pub impl @JavaLang.IsObject for TransformationMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransformationMethod with @JavaLang.IsObject::{as_object}

///|
let m_transformation_method__get_transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TransformationMethod", b"getTransformation", b"(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TransformationMethod#getTransformation(java.lang.CharSequence,%20android.view.View)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsView] TransformationMethod::get_transformation(
  self : TransformationMethod,
  arg0 : T0,
  arg1 : T1,
) -> @JavaLang.CharSequence? {
  let value = m_transformation_method__get_transformation.invoke_obj_obj_obj(
    self.0,
    arg0.to_char_sequence(),
    arg1.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_transformation_method__on_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TransformationMethod", b"onFocusChanged", b"(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TransformationMethod#onFocusChanged(android.view.View,%20java.lang.CharSequence,%20boolean,%20int,%20android.graphics.Rect)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @JavaLang.ToCharSequence,
  T4 : @AndroidGraphics.IsRect,
] TransformationMethod::on_focus_changed(
  self : TransformationMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Bool,
  arg3 : Int32,
  arg4 : T4,
) -> Unit {
  let args = m_transformation_method__on_focus_changed.borrow_args(5)
  let held0 = arg0.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.to_char_sequence()
  args.set_obj(1, held1)
  args.set_bool(2, arg2)
  args.set_i32(3, arg3)
  let held4 = arg4.as_rect().as_jobject()
  args.set_obj(4, held4)
  m_transformation_method__on_focus_changed.invoke_void(self.0, args)
  m_transformation_method__on_focus_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[T : @JniRuntime.JavaObject] TransformationMethod::cast(
  obj : T,
) -> TransformationMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.method.TransformationMethod`.
pub fn TransformationMethod::implement(
  get_transformation? : (@JavaLang.CharSequence?, @AndroidView.View?) -> @JavaLang.CharSequence? raise?,
  on_focus_changed? : (
    @AndroidView.View?,
    @JavaLang.CharSequence?,
    Bool,
    Int32,
    @AndroidGraphics.Rect?,
  ) -> Unit raise?,
) -> TransformationMethod raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/method/TransformationMethod"],
    (__sig, __args) => {
      if __sig ==
        "getTransformation(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;" &&
        __args.length() >= 2 {
        match get_transformation {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a1 : @AndroidView.View? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            match __cb(__a0, __a1) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else if __sig ==
        "onFocusChanged(Landroid/view/View;Ljava/lang/CharSequence;ZILandroid/graphics/Rect;)V" &&
        __args.length() >= 5 {
        match on_focus_changed {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a1 : @JavaLang.CharSequence? = match __args[1] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_bool(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            let __a4 : @AndroidGraphics.Rect? = match __args[4] {
              None => None
              Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2, __a3, __a4)
            None
          }
        }
      } else {
        None
      }
    },
  )
  TransformationMethod::from_jobject(__proxy)
}
