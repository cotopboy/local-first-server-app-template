# PowerShell Helper Scripts

These scripts are templates for Windows-first local apps.

Copy this folder into a new project, then adjust product names, entry points, PyInstaller spec paths, and license script paths.

| Script | Purpose |
| --- | --- |
| `setup-dev.ps1` | Create `.venv`, install Python dependencies, install npm dependencies. |
| `start-dev.ps1` | Start FastAPI in development/server mode. |
| `start-desktop-dev.ps1` | Start Electron desktop development mode. |
| `run-tests.ps1` | Run backend, unit, and E2E tests. |
| `build-backend.ps1` | Build backend executable with PyInstaller. |
| `build-installer.ps1` | Build the Windows installer. |
| `release-version.ps1` | Update version, test, build, and create release artifacts. |
| `generate-activation-code.ps1` | Generate a signed offline activation code. |
| `backup-dev-db.ps1` | Copy the development SQLite database to `backups/`. |
| `clean-build.ps1` | Remove build output directories safely. |
| `open-app-data.ps1` | Open the app data directory in Windows Explorer. |

Recommended first commands:

```powershell
.\scripts\setup-dev.ps1
.\scripts\start-dev.ps1
.\scripts\run-tests.ps1
```
