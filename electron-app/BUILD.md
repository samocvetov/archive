# Electron Build Scripts for Windows

## Quick Start

### Development Mode
```powershell
cd electron-app
npm install
npm start
```

### Production Build
```powershell
cd electron-app
npm run build
```

## Available Scripts

| Script | Description |
|--------|-------------|
| `npm start` | Launch in development mode |
| `npm run build` | Build for Windows (NSIS installer + portable) |
| `npm run build:win` | Build only for Windows |
| `npm run build:mac` | Build only for macOS |
| `npm run build:linux` | Build only for Linux |

## Requirements

- Node.js 18+
- Python 3.11+ (for backend)
- FFmpeg (for video processing)

## Output Files

After running `npm run build`, check the `dist/` folder:
- `Video Archive Setup x.x.x.exe` - NSIS installer
- `win-unpacked/` - Portable version
- `Video Archive x.x.x.exe` - Main executable

## Troubleshooting

### Build fails with "ENOENT" error
Make sure all dependencies are installed:
```powershell
npm cache clean --force
rm -rf node_modules
npm install
```

### App doesn't start after build
Check if backend is running on port 8000:
```powershell
netstat -ano | findstr :8000
```

### Missing DLL errors
Install Visual C++ Redistributable:
https://aka.ms/vs/17/release/vc_redist.x64.exe
