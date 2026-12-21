#!/usr/bin/env python3
"""Genera las texturas del menú principal de BITCOIN PROTOCOL
en el lenguaje visual de la imagen oficial de Sr. Stone
(assets/concepto-final/menu-principal-oficial-2026-12-20.jpg):
paneles PARALELOGRAMO inclinados (el borde derecho en
diagonal), cristal oscuro semitranslúcido con degradado,
borde fino claro, y para el estado de foco el borde NARANJA
BITCOIN con resplandor. Los cinco iconos van en trazo blanco
simple (el color lo pone el tema del botón: naranja al foco).

Salida en assets/ui/menu/: panel_normal.png, panel_hover.png,
panel_foco.png (solo borde+resplandor, centro transparente:
se dibuja ENCIMA del estado base) e icon_campana.png,
icon_online.png, icon_wallet.png, icon_settings.png,
icon_quit.png.

Las tres texturas de panel comparten geometría EXACTA para
que el borde naranja del foco caiga sobre el borde base.
Márgenes nine-patch (los fija main_menu.gd): izq/der 64,
arriba/abajo 18 — dentro de esos márgenes viven las esquinas
anguladas completas y el resplandor.

Uso: python3 tools/generar_texturas_menu.py
"""
from PIL import Image, ImageDraw, ImageFilter
import math
import os

SS = 4  # supersampling
W, H = 760, 176
PAD = 18        # aire horizontal para el resplandor
PAD_Y = 10      # aire vertical: el justo para el resplandor,
                # para que el panel llene el hueco del botón
                # y no asome el dibujado por arriba ni abajo
SLANT = 40      # desplazamiento del borde superior (el ángulo):
                # medido sobre el arte oficial el 2026-12-20, el
                # borde superior de cada panel va ≈13 px a la
                # derecha del inferior en ≈52 px de alto
                # (dx/dy ≈ 0,25); sobre los 156 px útiles de
                # esta textura: 0,25 × 156 ≈ 39 → 40
ORANGE = (255, 140, 26)
OUT = os.path.join(os.path.dirname(__file__), "..", "assets", "ui", "menu")


def panel_points(w=W, h=H):
    """Paralelogramo: arriba desplazado a la derecha (la
    inclinación del arte); bordes laterales en diagonal."""
    return [
        (PAD + SLANT, PAD_Y),          # sup-izq
        (w - PAD, PAD_Y),              # sup-der
        (w - PAD - SLANT, h - PAD_Y),  # inf-der
        (PAD, h - PAD_Y),              # inf-izq
    ]


def lerp(a, b, t):
    return tuple(int(a[i] + (b[i] - a[i]) * t) for i in range(len(a)))


def gradient(size, top, bottom):
    w, h = size
    img = Image.new("RGBA", (w, h))
    px = img.load()
    for y in range(h):
        c = lerp(top, bottom, y / max(1, h - 1))
        for x in range(w):
            px[x, y] = c
    return img


def make_panel(top, bottom, border, border_w, sheen_alpha):
    w, h = W * SS, H * SS
    pad, slant = PAD * SS, SLANT * SS
    pts = [(x * SS, y * SS) for (x, y) in panel_points()]
    # Relleno con degradado vertical, recortado al paralelogramo.
    fill = gradient((w, h),
                    tuple(list(top) + [255]), tuple(list(bottom) + [255]))
    mask = Image.new("L", (w, h), 0)
    # Alfa 250: el cristal del arte es semitranslúcido, pero
    # el botón real debe cubrir el DIBUJADO que tiene debajo;
    # con menos alfa la etiqueta pintada se transparenta y
    # reaparece la interfaz falsa que el diseño prohíbe.
    ImageDraw.Draw(mask).polygon(pts, fill=250)
    img = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    img.paste(fill, (0, 0), mask)
    d = ImageDraw.Draw(img)
    # Brillo de cristal: franja clara suave pegada al borde superior.
    sheen = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    ds = ImageDraw.Draw(sheen)
    ds.polygon([(pts[0][0], pts[0][1]), (pts[1][0], pts[1][1]),
                (pts[1][0], pts[1][1] + int(0.30 * h)),
                (pts[0][0], pts[0][1] + int(0.30 * h))],
               fill=(255, 255, 255, sheen_alpha))
    sheen = sheen.filter(ImageFilter.GaussianBlur(10 * SS))
    img = Image.alpha_composite(img, Image.composite(
        sheen, Image.new("RGBA", (w, h), (0, 0, 0, 0)), mask))
    d = ImageDraw.Draw(img)
    # Borde del paralelogramo.
    d.line(pts + [pts[0]], fill=tuple(list(border) + [255]),
           width=border_w * SS, joint="curve")
    img = img.resize((W, H), Image.LANCZOS)
    # Aplicar la opacidad del relleno (el degradado va opaco en
    # el lienzo grande; aquí se mezcla con su alfa de diseño).
    return img


def make_focus():
    """Overlay de foco: centro transparente (draw_center=false
    en el StyleBox), borde naranja nítido + resplandor suave."""
    w, h = W * SS, H * SS
    pts = [(x * SS, y * SS) for (x, y) in panel_points()]
    glow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    dg = ImageDraw.Draw(glow)
    for width, alpha in [(16, 46), (10, 80), (6, 120)]:
        dg.line(pts + [pts[0]], fill=ORANGE + (alpha,),
                width=width * SS, joint="curve")
    glow = glow.filter(ImageFilter.GaussianBlur(5 * SS))
    img = glow
    d = ImageDraw.Draw(img)
    d.line(pts + [pts[0]], fill=ORANGE + (255,), width=3 * SS,
           joint="curve")
    # Línea exterior fina más clara, el filo luminoso del arte.
    outer = [(pts[0][0] - 2 * SS, pts[0][1] - 2 * SS),
             (pts[1][0] + 2 * SS, pts[1][1] - 2 * SS),
             (pts[2][0] + 2 * SS, pts[2][1] + 2 * SS),
             (pts[3][0] - 2 * SS, pts[3][1] + 2 * SS)]
    d.line(outer + [outer[0]], fill=(255, 190, 90, 160),
           width=1 * SS, joint="curve")
    return img.resize((W, H), Image.LANCZOS)


# ---------------------------------------------------------------- iconos

S = 256  # lienzo de dibujo del icono (se reduce a 64)


def new_icon():
    img = Image.new("RGBA", (S * SS, S * SS), (0, 0, 0, 0))
    return img, ImageDraw.Draw(img)


def finish_icon(img):
    return img.resize((64, 64), Image.LANCZOS)


def icon_campana():
    img, d = new_icon()
    w = 13 * SS
    # Montaña: dos picos en línea quebrada.
    base = 196 * SS
    d.line([(28 * SS, base), (96 * SS, 84 * SS), (128 * SS, 140 * SS),
            (164 * SS, 96 * SS), (228 * SS, base)],
           fill=(255, 255, 255, 255), width=w, joint="curve")
    d.line([(28 * SS, base), (228 * SS, base)],
           fill=(255, 255, 255, 255), width=w)
    # Bandera sobre el pico mayor.
    d.line([(96 * SS, 84 * SS), (96 * SS, 34 * SS)],
           fill=(255, 255, 255, 255), width=11 * SS)
    d.polygon([(96 * SS, 34 * SS), (140 * SS, 46 * SS),
               (96 * SS, 60 * SS)], fill=(255, 255, 255, 255))
    return finish_icon(img)


def bust(d, cx, cy, r, w):
    d.ellipse([cx - r, cy - r, cx + r, cy + r],
              outline=(255, 255, 255, 255), width=w)
    # Hombros: arco inferior abierto.
    d.arc([cx - int(1.7 * r), cy + int(0.9 * r),
           cx + int(1.7 * r), cy + int(3.1 * r)],
          start=180, end=360, fill=(255, 255, 255, 255), width=w)


def icon_online():
    img, d = new_icon()
    w = 13 * SS
    bust(d, 66 * SS, 104 * SS, 31 * SS, w)    # figura izquierda
    bust(d, 190 * SS, 104 * SS, 31 * SS, w)   # figura derecha
    bust(d, 128 * SS, 88 * SS, 39 * SS, w)    # figura central
    return finish_icon(img)


def icon_wallet():
    img, d = new_icon()
    w = 12 * SS
    x0, y0, x1, y1 = 30 * SS, 62 * SS, 226 * SS, 196 * SS
    d.rounded_rectangle([x0, y0, x1, y1], radius=18 * SS,
                        outline=(255, 255, 255, 255), width=w)
    # Solapa: línea de la tapa superior.
    d.line([(x0, 100 * SS), (x1, 100 * SS)],
           fill=(255, 255, 255, 255), width=w)
    # Broche circular a la derecha.
    r = 17 * SS
    cx, cy = 186 * SS, 148 * SS
    d.ellipse([cx - r, cy - r, cx + r, cy + r],
              outline=(255, 255, 255, 255), width=w)
    d.ellipse([cx - 5 * SS, cy - 5 * SS, cx + 5 * SS, cy + 5 * SS],
              fill=(255, 255, 255, 255))
    return finish_icon(img)


def icon_settings():
    img, d = new_icon()
    cx = cy = 128 * SS
    # Dientes del engranaje (8 rectángulos rotados).
    teeth = Image.new("RGBA", img.size, (0, 0, 0, 0))
    dt = ImageDraw.Draw(teeth)
    tw, tl = 34 * SS, 52 * SS
    dt.rectangle([cx - tw // 2, cy - 108 * SS, cx + tw // 2,
                  cy - 108 * SS + tl], fill=(255, 255, 255, 255))
    for ang in range(0, 360, 45):
        img = Image.alpha_composite(img, teeth.rotate(
            -ang, center=(cx, cy), resample=Image.BICUBIC))
    d = ImageDraw.Draw(img)
    # Aro y buje.
    r_out, r_in, r_hub = 74 * SS, 52 * SS, 26 * SS
    d.ellipse([cx - r_out, cy - r_out, cx + r_out, cy + r_out],
              outline=(255, 255, 255, 255), width=(r_out - r_in))
    d.ellipse([cx - r_hub, cy - r_hub, cx + r_hub, cy + r_hub],
              outline=(255, 255, 255, 255), width=13 * SS)
    return finish_icon(img)


def icon_quit():
    img, d = new_icon()
    w = 15 * SS
    cx = 128 * SS
    # Arco de encendido con la abertura arriba.
    d.arc([cx - 74 * SS, 54 * SS, cx + 74 * SS, 202 * SS],
          start=-52, end=232, fill=(255, 255, 255, 255), width=w)
    # Vástago vertical.
    d.line([(cx, 30 * SS), (cx, 118 * SS)],
           fill=(255, 255, 255, 255), width=w)
    return finish_icon(img)


def main():
    os.makedirs(OUT, exist_ok=True)
    normal = make_panel((26, 35, 48), (8, 11, 17),
                        (148, 168, 194), 2, 26)
    normal.save(os.path.join(OUT, "panel_normal.png"))
    hover = make_panel((42, 55, 72), (13, 18, 26),
                       (205, 220, 238), 2, 40)
    hover.save(os.path.join(OUT, "panel_hover.png"))
    make_focus().save(os.path.join(OUT, "panel_foco.png"))
    icon_campana().save(os.path.join(OUT, "icon_campana.png"))
    icon_online().save(os.path.join(OUT, "icon_online.png"))
    icon_wallet().save(os.path.join(OUT, "icon_wallet.png"))
    icon_settings().save(os.path.join(OUT, "icon_settings.png"))
    icon_quit().save(os.path.join(OUT, "icon_quit.png"))
    print("texturas del menú generadas en", os.path.normpath(OUT))


if __name__ == "__main__":
    main()
