#pragma once
#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

namespace ps {
enum class InstanceLock { Acquired, Running, Failed };
// On Acquired, handle owns the single-instance mutex; otherwise it is null.
inline InstanceLock acquireInstance(const wchar_t* name,HANDLE& handle) {
    handle=CreateMutexW(nullptr,FALSE,name);
    const DWORD code=GetLastError();
    if(handle && code!=ERROR_ALREADY_EXISTS) return InstanceLock::Acquired;
    if(handle) { CloseHandle(handle);handle=nullptr;return InstanceLock::Running; }
    // An elevated instance's mutex denies an unelevated launch access: it is still running.
    return code==ERROR_ACCESS_DENIED ? InstanceLock::Running : InstanceLock::Failed;
}
}
