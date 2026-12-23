# sdl3.c3l

> **Status: Early Work-in-Progress**
> This repository is brand new and currently covers only a small fraction of SDL3.
> Expect frequent updates and occasional breaking changes as the bindings take shape.

This is a repository containing SDL bindings for the [C3 programming language](https://c3-lang.org). 

## Compatibility
* **SDL Version:** SDL 3.x
* **C3 Compiler:** `c3c` 0.8.x
* **Tested Platforms:** Linux x64 (Windows/macOS untested--PRs welcome!)

> Support may fluctuate, as C3 is also new-ish and has already had breaking changes to the C ABI system which may affect bindings in the future or lead to the necessity of significant refactoring.

## Binding Progress
- [x] Project initialization
- [ ] Window creation
- [ ] Sprite rendering
- [ ] Events and input devices
- [ ] Audio
- [ ] Text rendering

This roadmap is subject to change and features may be removed or added as necessary.

## What Works Right Now
*Coming soon*

## Contributions
Contributions are welcome, but not expected! If you would like to help expand coverage or cross-platform support:
1. **Follow existing conventions:** Keep function names in `snake_case`, remove `SDL_` prefixes inside the `sdl3` module.
2. **Pick an unchecked achievement** Feel free to open a PR for unimplemented achievements or make small improvements to already existing bindings.
3. **Platform testing:** If you get this working on other operating systems/platforms, PRs updating `manifest.json` are very much appreciated.

## License
These bindings are released under the MIT license.
SDL respectively is released under the Zlib license.
