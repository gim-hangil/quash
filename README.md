# Quash

A minimalist arcade survival game inspired by squash and Breakout, built with
[LÖVE](https://love2d.org/).

No bricks to break. Just a ball, a paddle, and the challenge of keeping the ball
in play.

## Features

- Minimalist 64×64 pixel art.
- Fast-paced, physics-driven gameplay.
- Ball spin that influences its trajectory and rebounds.
- Survival-focused gameplay with an emphasis on timing and reflexes.

## Getting Started

Requires [LÖVE 11.5](https://love2d.org/).

```sh
git clone https://github.com/gim-hangil/quash.git
cd quash
love .
```

## Libraries

- [hump](https://github.com/vrld/hump)
  - `gamestate` — Game state management.
  - `vector` — 2D vector mathematics.
- [knife](https://github.com/airstruck/knife)
  - `base` — Lightweight object-oriented programming.

All libraries are included in the repository. No additional installation is
required.

## Development Status

Quash is currently in early development. Gameplay mechanics, visuals, and
features are subject to change.

## License

Licensed under the [MIT License](LICENSE).

Third-party libraries are subject to their respective licenses.
