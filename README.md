_______________
# Aar318's New Computer Install

```diff
- !! USE AT YOUR OWN RISK. I am not responsible for any damage that may be caused by running this script
-      It is expected that you will fully read the script prior to running on any production systems !!
```
_______________
## How do I run this?

### Version 2.1.0

- Double-click `New Computer Install.exe` to run the complete original workflow.
- Double-click `New Computer Install GUI.bat` to download the current GitHub release and launch its selectable GUI (dark mode by default; light mode is available in the header).
- Double-click `New Computer Install GUI Local.bat` to test only the EXE or PowerShell source in the current folder; it never connects to GitHub.
- To test the local build before publishing it, run `.\New Computer Install.exe -Gui` from PowerShell.
- Run selected actions from PowerShell with `.\New Computer Install.exe -Actions TimeZone,FastStartup,WindowsUpdates`.
- Choose a preset with `-Preset Full`, `-Preset Minimal`, or use `-Preset Custom -Actions ...`. Omit `-Actions` to use the preset. Full remains the default. An explicitly blank list is rejected. Repairs and report export are opt-in.
- List every CLI action ID and description with `.\New Computer Install.exe -ListActions`.
- Rename directly from CLI with `.\New Computer Install.exe -Actions RenameComputer -ComputerName "OFFICE-PC"`.
- For optional CLI overrides, create a JSON file with one top-level object containing just the settings you want to change. For example, save `{ "PowerPlan": "Balanced" }` as `My Run Options.json` and pass `-SettingsFile ".\My Run Options.json"`. All omitted settings use their built-in defaults. Use JSON booleans such as `{"InstallGpuDrivers": false}`. Quoted values such as `"false"` are rejected.
- Double-click `Build New Computer Install.bat` to rebuild the EXE. The build script installs the `ps2exe` build module for the current user when needed.

The build batch shows source validation, build-module setup, and compilation stages. Its generated EXE contains a `requireAdministrator` manifest, so Windows requests elevation when the EXE launches. The generated EXE is ignored by Git and GitHub Desktop; publish it separately as a release asset when needed.

**Classic menu on Windows 11.** Finish any file transfers first. In PowerShell from the installer folder, run only the menu repair with this command.

```powershell
& '.\New Computer Install.exe' -Actions ClassicContextMenu -NoReboot
```

Alternatively, open the local GUI and use **Run this option now** for **Use classic Windows 10 context menu**. Full and Minimal also include it. Use the affected Windows account because these entries belong to the account running setup. Explorer restarts once. The action skips Windows 10 and Server.

The [updated two-entry workaround](https://www.winhelponline.com/blog/get-classic-full-context-menu-windows-11/) covers both Explorer registrations. **Applied** means both default values are empty strings. **Partial (1/2)** means one is configured. Setup preserves custom registrations and reports a conflict. Confirm with a normal right-click. Future updates can change this behavior. Shift + right-click opens the full menu on demand.

To undo the change, restore the pre-change JSON with only this action selected, then restart Explorer or sign out. A backup created through 2.0.6 covers only the first registration. Use your 2.1.0 pre-change backup to restore both.

On Windows Server the GUI and CLI identify client-only actions, including System Restore, Vantage/desktop OEM software, Windows 11 Widgets, the classic Windows 11 context-menu tweak, and the Windows 10 news feed. Server Core also skips actions that require the Explorer desktop. The run summary lists each selected action, its elapsed time, and whether it completed, failed, or was skipped. A platform skip does not make the run fail. Refreshing Explorer affects only the session running setup.

For selected settings with restorable data, setup creates a timestamped JSON settings backup under `%TEMP%\New Computer Install\Backups` before it applies selected changes. Manual backup reports an error if there is nothing to save. Automatic backup skips empty results so the latest useful backup stays available. Restore requires matching saved settings. Backups can be exported, imported, and restored per selected option. Live state indicators refresh in batches while the GUI is open: green is applied, red is not applied, and orange means partial, needs input, unavailable, or checked only when run. Every option has its own Run Now control, and its state is checked again automatically when the elevated operation finishes. Weather launched from the GUI closes its console automatically and loads the cached current-day forecast into the Weather details pane. Repairs have their own view with individual and Run All controls. The hardware-report option includes an embedded summary plus a View Full Report screen for the branded HTML export; the report header includes Ko-fi, Donate, localized generation time, and version attribution. Reports use one HTML/JSON pair per computer per day, replace that day when rerun, and retain the latest three days. The saved JSON also supplies the cached GUI summary without collecting the hardware inventory again. Weather and diagnostics alone skip the restore point and reboot prompt. For other runs on Windows clients the tool attempts one pre-change System Restore point per day, so rerunning after a reboot does not create a trail of duplicate restore points. Software installs, updates, bloatware removal, component cleanup, driver work, and other operations marked **Backup: No** are not automatically reversible.

The EXE checks its own Windows PowerShell module directory first, including when launched from PowerShell 7. This affects only the installer process. Multi-value settings can show **Partial**. Package checks marked **Check on run** require a fresh inventory during setup.

It's easy! Either download the .ps1 file, right click, and run with powershell (Additional option to now use [This-Batch-File](https://github.com/Hor318/New-Computer-Install/blob/main/New%20Computer%20Install%20Launch.bat) )... Or download the latest release from the release page (see changelog below for changes)
> [Releases](https://github.com/Hor318/New-Computer-Install/releases)

> [ChangeLog](https://github.com/Hor318/New-Computer-Install/blob/main/Changelog.md)

The compiled installer requests administrator access at launch. When you open the GUI directly from the PowerShell source, it requests elevation when starting an operation. Each operation writes its own timestamped transcript in `C:\Windows\Temp`.

The header shows **v2.1.0 by Hor318** and the first 12 characters of the running EXE or PS1's SHA-256. Each transcript records the full hash and path. Use **Open this run's log** beside the status message to open that operation's transcript, including after a failed run. The button becomes available when the file exists. The local launcher waits for the GUI and returns its exit code. Closing the GUI during an operation waits for that child. After several operations, the GUI returns the latest operation's result. The GUI and compiled EXE use the included project icon.

The included build batch compiles the PowerShell script as a console-capable EXE so full-run and selected-run output remains visible.

The installer suppresses repeated PowerShell and Chocolatey download progress while keeping milestones and failures in the log. It prepares PackageManagement, PowerShellGet, NuGet, and PSWindowsUpdate automatically. Running Windows Updates by itself also checks and repairs PSWindowsUpdate as needed. On a PC where Windows PowerShell defaults to Restricted, the installer uses RemoteSigned for its own process while loading modules. Group Policy takes precedence.

Each selected action reports its own failures and the installer continues with the remaining actions. Driver searches use the Windows Update source configured on the PC. A reversible action is skipped if its settings could not be backed up. For example, a DISM default-association export failure skips Default Apps while the other backed-up settings can still be applied. An incomplete action run exits with code `1` after printing the summary and writing the session log.

**Install manufacturer support software** runs during the software phase of both Full and Minimal setup. It reads the system manufacturer reported by Windows, independently of editable OEM branding. No parameters are required. Other manufacturers are skipped. The same action is available in the GUI or individually as `-Actions OemSoftware`.

| Hardware | Automatic install |
| --- | --- |
| Dell | Dell Command Update and its .NET Desktop Runtime. Setup recognizes an installed Universal edition. Windows on ARM uses Dellâ€™s signed native 5.7.1 installer and both required runtime architectures. Dell determines model eligibility. |
| Lenovo (desktop Windows) | Installs Lenovo Vantage from the Store or keeps the existing Commercial edition. Setup can register an existing Store-signed app for the setup account. It installs missing System Interface Foundation on Intel/AMD Windows and prefers the signed service setup bundled with the app. The Lenovo catalog supplies a fallback. Setup checks the Lenovo package family, gives Windows up to 30 seconds each for Store registration and service registration, and handles a paused or transitioning service. The transcript identifies the registered app and the running Windows service separately. |
| HP / Hewlett-Packard | HP Support Assistant and its Visual C++ library dependency. HP does not offer Support Assistant for Windows on ARM. |

On Windows Server, setup skips the desktop support utilities. The DeviceHealth action handles server driver discovery.

The action requires internet access to the applicable package sources. Package or policy failures appear in the action summary and the remaining setup continues. Installing a manufacturer utility does not trigger a BIOS or firmware update.

Chrome setup runs automatically when Google Chrome is selected. If WinGet rejects the catalog hash, setup downloads the current Chrome Enterprise MSI from Google for the native Windows architecture (x86, x64, or ARM64). It verifies the Google LLC signature and MSI product, installs silently, and checks the machine-wide browser version and web registrations. The same recovery is available when package managers are missing or report success without a usable machine installation. A missing Chrome or Adobe registration is reported individually, so the other application's new-profile defaults can still be provisioned.

The common software step handles each optional GPU package separately. If AMD Adrenalin returns error 182, setup checks every detected AMD display adapter for a healthy device and a matching signed driver. When those checks pass, setup keeps the driver and logs that Adrenalin was skipped. An unverified driver or another package error appears in the action summary.

**Configure DNS provider** keeps static, DHCP-provided, and policy-configured DNS on desktops and servers. The default Dynamic selection makes no DNS writes or cache flush. An optional provider is used only when an active adapter has an IPv4 DNS binding and both address families have no DNS configured. Adapters without a DNS binding are skipped. Restoring a saved DNS backup is an explicit operation.

**Disable Fast Startup** backs up the local setting, writes `HiberbootEnabled` as DWORD zero, and reads it back. The GUI and log report a conflict when Group Policy requires Fast Startup. Hibernation remains available if it was enabled.

The News and Interests policy applies to supported Windows 10 editions. On desktop PCs, **Keep network adapters powered** only changes physical adapters that expose the power-off setting.

**Repair devices and missing drivers** rescans the current PC, enables disabled devices, and attempts to restart devices reporting Code 43. It checks regular and optional Windows Update driver offers against hardware and compatible IDs. For unresolved devices, it automatically searches the Microsoft Update Catalog by hardware ID when the PC's update policies permit public driver downloads. It checks Windows release, architecture, SHA-256, and Microsoft driver signatures before asking Windows to install matching packages. On Windows Server it also searches by device-specific PCI compatible IDs and matches Server Catalog release labels against the installed Windows build. After Windows Update, a server with one unresolved PCI device searches the Catalog first. If that device remains unresolved, or multiple devices need repair on an x64 Lenovo server, setup downloads a SHA-256-verified copy of Lenovo XClarity Essentials OneCLI and asks it to discover applicable drivers for the local machine and OS. It requests device drivers only. Managed update-source restrictions apply to both public fallbacks. Setup rechecks device status after each source and stops when the devices are healthy or a reboot is required. OneCLI scan progress updates in place in an interactive console. The transcript records one scan result and preserves vendor warnings. Setup avoids automatically enabling or forcing a device restart on a server storage controller. The log records unresolved devices and their IDs. Dell PERC, HPE Smart Array, Broadcom MegaRAID and other PCI controllers use this same hardware-ID search. Setup prioritizes the OEM subsystem ID, including IDs derived from the device instance. Availability depends on what the vendor publishes for the installed Windows Server release.

For an OEM-only RAID driver, put its extracted INF, CAT, and payload files together under `Drivers\Storage` beside the EXE or PS1. Windows Server checks that folder before Windows Update. It selects matching storage-controller INFs with a valid Microsoft-signed catalog and lets Windows validate and rank the package. An explicit `-DriverSource` takes precedence.

```powershell
& '.\New Computer Install.exe' -Actions DeviceHealth -DriverSource 'E:\OEM Drivers' -NoReboot
```

*Alternatively you can run the [New Computer Install Downloader.ps1](https://github.com/Hor318/New-Computer-Install/blob/main/New%20Computer%20Install%20Downloader.ps1) to download the latest version and launch it automatically*
_______________
## What does it do?

This is a summary of the script's functions

1. Installs Prerequisites for the script to run
      - WinGet, with Chocolatey retained as a fallback
      - Nuget
      - Verifies the installed Windows PowerShell version (5.1 recommended)
      - PSWindowsUpdate Module
      - The common software step installs optional Radeon and GeForce packages when matching graphics hardware is detected
2. Prefill and edit OEM support information
3. Display wttr.in's detailed local forecast for the current day
4. Disable various settings and features
5. Enable Plug and Play devices that may not be showing up
6. Install missing drivers for devices
7. Remove bundled bloatware and machine-registered McAfee products using a list of named removal targets
8. Set the time zone to Eastern by default. Change it in the GUI or with the JSON setting `TimeZone`. Workgroup PCs use time.nist.gov unless Windows time policy applies. Domain members keep their configured source
9. Set Windows Updates default settings
10. Set various quality of life settings
11. Tweak the interface display settings  
12. Rename the computer from the GUI or CLI, with an automatic prompt for default DESKTOP/WIN names
13. Offer to reboot to apply various changes
14. Provision Chrome as the web default and Adobe Reader as the PDF default for new Windows profiles
15. Install AdGuard in Chrome and Edge for current and future browser profiles
16. Enable supported Storage Sense maintenance, Win32 long paths, and visible file extensions
17. Apply privacy defaults that disable advertising ID, activity upload, tailored experiences, peer update sharing, and location access
18. Preserve current DNS on every adapter by default. An optional provider (Cloudflare, Quad9, Google, or AdGuard) fills only active IPv4-capable adapters without configured IPv4 or IPv6 DNS.
19. Show live applied-state checks and provide opt-in Windows, Update, network, and WinGet repairs
20. Preview and export a CIM-based hardware and health report as HTML and JSON

_______________
## Features

> The features listed apply to the system unless [User] is specified
>
> This is a list of features, but not necessarily in the order they are executed:

    - Add 'This PC' to the desktop [User]
    - Activate High Performance by default, or Balanced if selected. On devices with a lid switch, setup then sets plugged-in lid close to **Do nothing**. Battery lid behavior is preserved.
    - Auto Arrange icons and align them to tiles [User]
    - Enable monthly Storage Sense cleanup and start Windows' built-in component cleanup task
    - Detects and installs drivers for GPU
    - Disable app suggestions and installation for OEM / Subscription apps [User]
    - Block automatic Store app updates and promoted consumer app delivery
    - Disable fast startup
    - Disable first login animation (Hi! We're installing...)
    - Prefer IPv4 without disabling required Windows IPv6 components
    - Hide Meet Now through machine policy
    - Disable News and Interests on supported Windows 10 editions through machine policy
    - Disable show suggestions in the start menu [User]
    - Keep Microsoft Defender SmartScreen enabled for downloaded applications
    - Disable Windows Customer Experience Improvement reporting through machine policy
    - Disable windows from managing default printers [User]
    - Discover PnP devices
    - Display the network button on the lock screen
    - Display the shutdown button on the lock screen
    - Enable legacy F8 boot menu
    - Enable legacy Windows Photo Viewer
    - Enable Win32 long-path support for compatible applications
    - Enable restore points and set a default 10 gb of shadow copy storage
    - Enable verbose login status messages
    - Hide People Taskbar icon [User]
    - Hide Task View on the taskbar [User]
    - Hide Windows Ink Workspace [User]
    - Install a basic set of software through WinGet first, with Chocolatey as a fallback (7-Zip / Adobe Reader / Google Chrome / Java via Eclipse Temurin OpenJDK / Edge)
    - Install missing drivers for hardware
    - Install available detected windows updates
    - Launch explorer processes in a separate process [User]
    - Edit OEM manufacturer, support phone, support URL, and logo information
    - Open File Explorer to This PC [User]
    - Show file name extensions in File Explorer [User]
    - Prevent windows from turning off network adapter to save power
    - Remove a conservative list of known consumer and promotional bloatware without deleting unknown Windows components
    - Remove registered McAfee / WebAdvisor desktop products and provisioned Store packages
    - Remove the Windows 11 Web Experience Pack for the account running setup
    - Configure the classic context menu for Windows 11 (see the compatibility note above)
    - Set editable Windows Update active hours, defaulting to 8 PM through 5 AM when the fields are blank
    - Set the computer name from GUI, CLI, or a prompt for default names
    - Set default control panel view [User]
    - Set default time zone to Eastern (can change the TimeZone setting)
    - Turn off App Suggestions [User]
    - Turn off silent installation of Suggested Apps [User]
    - Turn on Num Lock at startup
    - Provision Chrome and Adobe Reader default associations for every new Windows profile
    - Offer removable AdGuard extensions from the official Chrome and Edge stores for all browser profiles
    - Choose Full (default), Minimal, or Custom GUI/CLI presets
    - Run repair tools separately: DISM/SFC, Windows Update reset, network reset, and WinGet repair
    - Export a modern hardware and health report without legacy WMI or `Win32_Product`
    - Optionally disable Windows Copilot, Recall, Click to Do, Edge AI, and Notepad Rewrite policies, with a separate Copilot Appx removal choice

Windows protects the current user's default-app choices with a signed UserChoice value. The installer therefore uses Microsoft's supported DISM provisioning path, which applies Chrome and Adobe defaults automatically to **new** Windows profiles without overriding an existing user's choice. The AdGuard action registers the official store extension for each selected browser on desktops and servers. The browser may prompt each user to enable it. Users can disable or remove it in their profile. Rerunning the action migrates the exact force-list entries written by older versions. Separately enforced organization policies still apply.

The Windows AI action is inspired by [zoicware/RemoveWindowsAI](https://github.com/zoicware/RemoveWindowsAI), but intentionally uses a small business-safe subset. It is disabled in both Full and Minimal presets. CoreAI/CBS packages, Defender components, system files, and scheduled tasks are preserved; only the explicitly named Copilot Appx packages can optionally be removed.

_______________
> Additional features courtesy of [Sophia script](https://github.com/farag2/Windows-10-Sophia-Script)

    - Keep Microsoft Defender SmartScreen enabled for downloaded applications
    - Disable silent installing of apps [User]
    - Disable windows from managing default printers [User]
    - Disable windows ink workspace [User]
    - Enable Num Lock on boot
    - Set default control panel view to large icons
    - Set Windows Explorer to launch in separate processes [User]
    - Set Windows Explorer to launch to This PC

_______________
### A detailed log of the installation process can be found here
> Example in `%WINDIR%\Temp`: `Aar318's New Computer Install-2026-12-07_14.30.00-<run ID>.log`
_______________
