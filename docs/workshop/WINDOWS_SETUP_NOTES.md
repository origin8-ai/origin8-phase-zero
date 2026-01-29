# Windows Setup Notes

## Known Issue: npm Optional Dependencies on Windows

There is a known npm bug on Windows where optional dependencies for native modules (like `@rollup/rollup-win32-x64-msvc`) are not correctly installed.

### Symptom

```
Error: Cannot find module @rollup/rollup-win32-x64-msvc
```

### Solution 1: Use pnpm (Recommended)

```powershell
# Install pnpm globally
npm install -g pnpm

# In apps/web directory
pnpm install

# Run tests
pnpm test
```

### Solution 2: Use Yarn

```powershell
# Install yarn globally (if not already)
npm install -g yarn

# In apps/web directory
yarn install

# Run tests
yarn test
```

### Solution 3: Manual npm Workaround

```powershell
cd apps/web

# Clear everything
Remove-Item -Recurse -Force node_modules
Remove-Item -Force package-lock.json

# Install with legacy peer deps
npm install --legacy-peer-deps

# If still failing, manually install the Windows rollup package
npm install @rollup/rollup-win32-x64-msvc --no-save
```

### Solution 4: Use WSL (Windows Subsystem for Linux)

If you have WSL installed:

```bash
# In WSL terminal
cd /mnt/c/origin8-phase-zero/apps/web
npm install
npm test
```

## References

- [npm issue #4828](https://github.com/npm/cli/issues/4828)
- [Rollup Windows installation](https://github.com/rollup/rollup/issues/4699)
