///|
/// This is the encapsulation of a JavaScript execution world in which to inject JavaScript.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionWorld>
/// java: androidx.webkit.JavaScriptExecutionWorld
pub struct JavaScriptExecutionWorld(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionWorld with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionWorld with fn from_jobject(
  obj,
) {
  JavaScriptExecutionWorld(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionWorld with fn static_class_name() {
  Some(b"androidx/webkit/JavaScriptExecutionWorld")
}

///|
pub impl Eq for JavaScriptExecutionWorld with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JavaScriptExecutionWorld with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavaScriptExecutionWorld with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavaScriptExecutionWorld with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavaScriptExecutionWorld with Eq::{equal, not_equal}

///|
pub extend JavaScriptExecutionWorld with Hash::{hash_combine, hash}

///|
pub extend JavaScriptExecutionWorld with Show::{output, to_string}

///|
pub impl @debug.Debug for JavaScriptExecutionWorld with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JavaScriptExecutionWorld",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavaScriptExecutionWorld with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavaScriptExecutionWorld {
  fn as_java_script_execution_world(Self) -> JavaScriptExecutionWorld
}

///|
pub impl IsJavaScriptExecutionWorld for JavaScriptExecutionWorld with fn as_java_script_execution_world(
  self,
) {
  self
}

///|
pub extend JavaScriptExecutionWorld with IsJavaScriptExecutionWorld::{
  as_java_script_execution_world,
}

///|
pub impl @JavaLang.IsObject for JavaScriptExecutionWorld with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionWorld with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionWorld#PAGE_WORLD_NAME>
pub const JavaScriptExecutionWorld_PAGE_WORLD_NAME : String = ""

///|
let m_java_script_execution_world__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptExecutionWorld", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionWorld#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JavaScriptExecutionWorld::equals(
  self : JavaScriptExecutionWorld,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_java_script_execution_world__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_java_script_execution_world__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptExecutionWorld", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionWorld#hashCode()>
pub fn JavaScriptExecutionWorld::hash_code(
  self : JavaScriptExecutionWorld,
) -> Int32 {
  let value = m_java_script_execution_world__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_java_script_execution_world__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptExecutionWorld", b"<init>", b"(Ljava/lang/String;Landroid/webkit/WebView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionWorld#JavaScriptExecutionWorld(java.lang.String,%20android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] JavaScriptExecutionWorld::new(
  name : String,
  web_view : T,
) -> JavaScriptExecutionWorld {
  let args = m_java_script_execution_world__new.borrow_args(2)
  args.set_string(0, name)
  let held1 = web_view.as_web_view().as_jobject()
  args.set_obj(1, held1)
  let made = m_java_script_execution_world__new.invoke_new(args)
  args.drop_locals()
  m_java_script_execution_world__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => JavaScriptExecutionWorld::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JavaScriptExecutionWorld::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JavaScriptExecutionWorld::cast(
  obj : T,
) -> JavaScriptExecutionWorld? {
  @JniRuntime.cast(obj.as_jobject())
}
