from PIL import Image, ImageDraw, ImageFilter, ImageFont
from pathlib import Path

out_dir = Path('assets/images')
out_dir.mkdir(parents=True, exist_ok=True)
out_path = out_dir / 'quantum_girl_profile.png'

W = 2048
H = 2048

# Create cosmic gradient background
img = Image.new('RGB', (W, H), '#000000')
draw = ImageDraw.Draw(img)
for i in range(H):
    # radial-ish gradient from center left-top
    r = int(10 + (i / H) * 40)
    g = int(5 + (i / H) * 20)
    b = int(30 + (1 - (i / H)) * 200)
    draw.line([(0, i), (W, i)], fill=(r, g, b))

# Add soft nebula blobs
neb = Image.new('RGBA', (W, H), (0, 0, 0, 0))
nd = ImageDraw.Draw(neb)
nd.ellipse((W*0.1, H*0.05, W*0.6, H*0.55), fill=(120, 10, 180, 80))
nd.ellipse((W*0.35, H*0.45, W*0.95, H*0.95), fill=(10, 40, 220, 80))
neb = neb.filter(ImageFilter.GaussianBlur(100))
img = Image.alpha_composite(img.convert('RGBA'), neb).convert('RGB')

# Draw a simple silhouette (back view with veil and backpack)
sil = Image.new('RGBA', (W, H), (0,0,0,0))
sd = ImageDraw.Draw(sil)
# torso/backpack
sd.ellipse((W*0.35, H*0.38, W*0.65, H*0.75), fill=(20,20,40,255))
# head
sd.ellipse((W*0.43, H*0.22, W*0.57, H*0.36), fill=(20,20,40,255))
# veil - flowing shape
sd.polygon([(W*0.42,H*0.24),(W*0.25,H*0.5),(W*0.45,H*0.9),(W*0.58,H*0.9),(W*0.62,H*0.6),(W*0.57,H*0.34)], fill=(30,10,60,255))
# backpack straps
sd.line([(W*0.45,H*0.42),(W*0.48,H*0.6)], fill=(40,40,60,255), width=30)
sd.line([(W*0.55,H*0.42),(W*0.52,H*0.6)], fill=(40,40,60,255), width=30)

# Add neon disintegration shards at right shoulder
shards = Image.new('RGBA',(W,H),(0,0,0,0))
sh = ImageDraw.Draw(shards)
import random
for i in range(600):
    x = int(W*0.57 + random.uniform(-0.02,0.15)*W)
    y = int(H*0.34 + random.uniform(-0.02,0.2)*H)
    r = random.randint(1,6)
    col = (random.randint(80,160), random.randint(100,200), random.randint(200,255), random.randint(120,255))
    sh.ellipse((x-r,y-r,x+r,y+r), fill=col)

shards = shards.filter(ImageFilter.GaussianBlur(0.6))

# Overlay fractal-like lines and symbols (simple dots/lines mimicking data streams)
stream = Image.new('RGBA',(W,H),(0,0,0,0))
st = ImageDraw.Draw(stream)
for i in range(40):
    sx = W*0.55
    sy = H*0.3 + i*(H*0.01)
    ex = sx + random.uniform(0.05,0.25)*W
    ey = sy + random.uniform(-0.08,0.18)*H
    st.line([(sx,sy),(ex,ey)], fill=(120,160,255,180), width=2)
    # add small math-like symbols (simple plus/minus as placeholder)
    st.text((ex,ey), "+", fill=(180,220,255,200))

# Combine layers
combined = Image.alpha_composite(img.convert('RGBA'), sil)
combined = Image.alpha_composite(combined, shards)
combined = Image.alpha_composite(combined, stream)

# Add soft rim lighting
rim = Image.new('RGBA',(W,H),(0,0,0,0))
rd = ImageDraw.Draw(rim)
for i in range(1,200):
    rd.ellipse((W*0.42-i*3, H*0.22-i*3, W*0.58+i*3, H*0.9+i*3), outline=(120,80,255, int(40/(i*0.02)+10)))
rim = rim.filter(ImageFilter.GaussianBlur(80))
combined = Image.alpha_composite(combined, rim)

# Final color pop
final = combined.convert('RGB').filter(ImageFilter.UnsharpMask(radius=2, percent=150, threshold=3))

final.save(out_path, quality=95)
print('Saved', out_path)
