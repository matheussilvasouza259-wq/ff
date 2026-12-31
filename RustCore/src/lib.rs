use std::ffi::CStr;
use std::os::raw::c_char;
use std::sync::atomic::{AtomicBool, Ordering};

static BRIDGE_READY: AtomicBool = AtomicBool::new(false);

#[no_mangle]
pub extern "C" fn ext_bridge_init(pairing_path: *const c_char) -> bool {
    if pairing_path.is_null() {
        return false;
    }
    let Ok(path_str) = unsafe { CStr::from_ptr(pairing_path) }.to_str() else {
        return false;
    };
    if path_str.trim().is_empty() || !std::path::Path::new(path_str).exists() {
        BRIDGE_READY.store(false, Ordering::Release);
        return false;
    }
    // Ponto de integracao com lockdownd/AFC/HouseArrest (crate idevice) no build macOS/iOS.
    BRIDGE_READY.store(true, Ordering::Release);
    true
}

#[no_mangle]
pub extern "C" fn ext_bridge_is_ready() -> bool {
    BRIDGE_READY.load(Ordering::Acquire)
}

#[no_mangle]
pub extern "C" fn ext_bridge_shutdown() {
    BRIDGE_READY.store(false, Ordering::Release);
}
