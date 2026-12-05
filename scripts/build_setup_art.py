from PIL import Image, ImageDraw, ImageFont
from pathlib import Path

assets = Path("assets")
logo = Image.open(assets / "iptv_icon.png").convert("RGBA")

def graphic(size, name):
    w, h = size
    im = Image.new("RGB", size)
    p = im.load()
    for y in range(h):
        for x in range(w):
            t = (x / w + y / h) / 2
            a, b = (10, 24, 52), (13, 151, 125)
            p[x, y] = tuple(round(u + (v-u)*t) for u,v in zip(a,b))
    d = ImageDraw.Draw(im, "RGBA")
    d.ellipse((w*.30, -h*.10, w*1.65, h*.64), fill=(39, 133, 230, 70))
    d.ellipse((-w*.9, h*.58, w*.8, h*1.18), fill=(255, 155, 78, 90))
    icon = logo.copy()
    icon.thumbnail((int(w*.66), int(h*.52)), Image.Resampling.LANCZOS)
    im.paste(icon, ((w-icon.width)//2, int(h*.19)), icon)
    if h > 100:
        try:
            font = ImageFont.truetype("C:/Windows/Fonts/segoeuib.ttf", 15)
        except OSError:
            font = ImageFont.load_default()
        d.text((w/2, h*.68), "BANG IPTV", font=font, anchor="mm", fill="white")
        d.text((w/2, h*.75), "WINDOWS SETUP", anchor="mm", fill=(214,245,239))
    im.save(assets / name)

graphic((164,314), "setup_welcome.bmp")
graphic((55,58), "setup_header.bmp")
