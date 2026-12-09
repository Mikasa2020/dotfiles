#!/usr/bin/env python3
"""Choose black or white bar text from the wallpaper area behind the bar."""

import argparse
import json
import math

import numpy as np
from PIL import Image, ImageOps


def choose_light_background(image, screen_width, screen_height, bar_height, side, zoom):
    image = ImageOps.exif_transpose(image).convert("RGB")
    image_width, image_height = image.size

    # Background.qml scales the image to cover the screen, applies workspaceZoom,
    # then centers it when workspace parallax is at its resting position.
    scale = max(screen_width / image_width, screen_height / image_height) * zoom
    visible_width = screen_width / scale
    visible_height = screen_height / scale
    left = (image_width - visible_width) / 2
    top = (image_height - visible_height) / 2
    strip_height = min(bar_height, screen_height) / scale
    if side == "bottom":
        top += visible_height - strip_height

    strip = image.crop((left, top, left + visible_width, top + strip_height))
    # Keep horizontal variation while discarding image resolution and noise.
    strip = strip.resize((256, 16), Image.Resampling.BOX)
    rgb = np.asarray(strip, dtype=np.float64) / 255.0
    linear = np.where(rgb <= 0.04045, rgb / 12.92, ((rgb + 0.055) / 1.055) ** 2.4)
    luminance = linear @ np.array([0.2126, 0.7152, 0.0722])

    black_contrast = (luminance + 0.05) / 0.05
    white_contrast = 1.05 / (luminance + 0.05)

    def score(contrast):
        log_contrast = np.log(contrast)
        return float(log_contrast.mean() + 0.25 * np.quantile(log_contrast, 0.1))

    return score(black_contrast) >= score(white_contrast)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image")
    parser.add_argument("screen_width", type=int)
    parser.add_argument("screen_height", type=int)
    parser.add_argument("bar_height", type=int)
    parser.add_argument("side", choices=("top", "bottom"))
    parser.add_argument("zoom", type=float)
    args = parser.parse_args()

    if min(args.screen_width, args.screen_height, args.bar_height) <= 0 or not math.isfinite(args.zoom) or args.zoom <= 0:
        parser.error("screen dimensions, bar height, and zoom must be positive")

    with Image.open(args.image) as image:
        light = choose_light_background(
            image, args.screen_width, args.screen_height,
            args.bar_height, args.side, args.zoom,
        )
    print(json.dumps({"light": light}))


if __name__ == "__main__":
    main()
