AMR Windows Utility — Phase 2 packaging layout
Target: Windows 10/11 x64, Windows PowerShell 5.1

Portable:
1. Extract the Portable folder anywhere writable.
2. Double-click Run_AMR_Utility.cmd.
3. The script relaunches itself in STA and requests elevation when needed.
4. Shared application data remains under %ProgramData%\AMR-Utility.

Installer source:
- Open Installer\AMR_Windows_Utility.iss in Inno Setup on Windows.
- Compile it to create Setup.exe.
- The .iss references files in the sibling Portable folder.

Important:
This ZIP is a build/source package. It does not contain a compiled Setup.exe.
The package has not yet been compiled or tested on Windows.

Phase 7: background icon decoding with two worker tasks, frozen WPF images, and small UI publish batches. The UI replaces only changed catalog entries instead of refreshing the entire view. Test on Windows; PowerShell and Inno Setup were not available in the packaging environment.
