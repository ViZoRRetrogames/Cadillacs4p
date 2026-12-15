import sys; sys.path.insert(0,__import__('os').path.dirname(__import__('os').path.abspath(__file__))); from gfx import *
from PIL import Image
def render(g,rows,col0,scale=6,pal=None):
    # rows: list of list of tile codes; col0 = starting column (for parity)
    h=len(rows)*8; w=max(len(r) for r in rows)*8
    im=Image.new('RGB',(w,h))
    for ry,r in enumerate(rows):
        for cx,t in enumerate(r):
            half=(col0+cx)&1
            for y in range(8):
                for x in range(8):
                    c=pix8(g,t*64,y,x,half)
                    v=(0,0,0) if c==15 else ((c*17,c*17,255-c*10) if pal is None else pal[c])
                    im.putpixel((cx*8+x,ry*8+y),v)
    return im.resize((w*scale,h*scale),Image.NEAREST)
