# ModuleForgeCaseTest

Minimal integration-test fixture for the [ModuleForge](https://github.com/adrian-andersson/ModuleForge) project. Not intended for general use.

---

## What This Module Is

ModuleForge includes a function `Resolve-MFModuleCase` that detects and repairs a specific cross-platform failure mode: when PSResourceGet installs a module to a **lowercase folder** on a case-sensitive filesystem (Linux, Mac), the folder name no longer matches the manifest basename, and both `Get-Module` and `Import-Module` fail.

This module exists solely to test that repair path in Pester-testing. Mocking a module install is insufficient for this as the test needs an actual module on PSGallery, installed via PSResourceGet, with a real manifest and a real folder structure on disk.

---

## What problem is this solving exactly ?

NuGet V3 specification explicitely requires all artifacts to be in lower case. PSResourceGet and PowerShell modules both generally expect PascalCase. Since PSResourceGet names the module folder after the NuGet artifact name, that means that if you use PSResourceGet with a V3 NuGet repository (such as Azure-DevOps or GitHub Packages), your module gets installed into a lower-case named folder.

However, on case-sensitive systems, this creates a problem, as `Get-Module`, `Import-Module` can only discover modules where the module manifest name matches exactly (including casing) the module folder name.

The work-around is simple, but still needs actioning: Rename the folder to whatever the basename of the manifest is

---

## What It Contains

A single exported function:

```powershell
Get-MFCaseTestValue
```

Returns a fixed known string. After `Resolve-MFModuleCase` repairs the folder casing, the integration test imports this module and calls this function to confirm the module is not just technically discoverable, but genuinely importable and functional.

---

## Why It Is On PSGallery

The integration test installs this module via `Install-PSResource` as part of its `BeforeAll` setup. PSGallery is the only realistic install source for a cross-platform test that needs to replicate exactly what happens in a real NuGet/PSResourceGet install — including the lowercase folder behaviour on Linux.

The module is kept intentionally minimal and versioned conservatively. It will not change in ways that break the tests that depend on it.

---

## Who Should Use This

Nobody, really, unless you are contributing to or debugging ModuleForge's integration test suite. If you are looking for utilities that do something useful, this is not the module you want.

---

## Related

- [ModuleForge](https://github.com/adrian-andersson/ModuleForge) - the project this module supports
- `Resolve-MFModuleCase` - the function under test
