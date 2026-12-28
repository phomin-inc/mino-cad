#!/usr/bin/env python3
"""Standalone STL generator (no OpenSCAD needed). Units mm. Original parametric geometry."""

import math,struct,os
class Mesh:
    def __init__(self): self.tris=[]
    def tri(self,a,b,c): self.tris.append((a,b,c))
    def quad(self,a,b,c,d): self.tri(a,b,c); self.tri(a,c,d)
    @staticmethod
    def _rot(p,rx=0,ry=0,rz=0):
        x,y,z=p
        for ang,ax in ((rx,'x'),(ry,'y'),(rz,'z')):
            if not ang: continue
            r=math.radians(ang); c,s=math.cos(r),math.sin(r)
            if ax=='x': y,z=y*c-z*s,y*s+z*c
            elif ax=='y': x,z=x*c+z*s,-x*s+z*c
            else: x,y=x*c-y*s,x*s+y*c
        return (x,y,z)
    def box(self,cx,cy,cz,sx,sy,sz,rx=0,ry=0,rz=0):
        pts=[]
        for dz in (-sz/2,sz/2):
            for dy in (-sy/2,sy/2):
                for dx in (-sx/2,sx/2):
                    q=self._rot((dx,dy,dz),rx,ry,rz); pts.append((cx+q[0],cy+q[1],cz+q[2]))
        # pts: z-,y-,x- / x+ / y+,x- / x+ / then z+
        for a,b,c,d in [(0,1,3,2),(4,6,7,5),(0,4,5,1),(2,3,7,6),(0,2,6,4),(1,5,7,3)]:
            self.quad(pts[a],pts[b],pts[c],pts[d])
    def tapered_box(self,cx,cy,z0,z1,sx0,sy0,sx1,sy1):
        b=[(cx-sx0/2,cy-sy0/2,z0),(cx+sx0/2,cy-sy0/2,z0),(cx+sx0/2,cy+sy0/2,z0),(cx-sx0/2,cy+sy0/2,z0)]
        t=[(cx-sx1/2,cy-sy1/2,z1),(cx+sx1/2,cy-sy1/2,z1),(cx+sx1/2,cy+sy1/2,z1),(cx-sx1/2,cy+sy1/2,z1)]
        self.quad(b[3],b[2],b[1],b[0]); self.quad(t[0],t[1],t[2],t[3])
        for i in range(4):
            j=(i+1)%4; self.quad(b[i],b[j],t[j],t[i])
    def cylinder(self,cx,cy,cz,r,h,axis='z',seg=28,r2=None):
        r2=r if r2 is None else r2; rings=[]
        for end,rr in ((-h/2,r),(h/2,r2)):
            ring=[]
            for i in range(seg):
                a=2*math.pi*i/seg; u,v=rr*math.cos(a),rr*math.sin(a)
                if axis=='z': ring.append((cx+u,cy+v,cz+end))
                elif axis=='y': ring.append((cx+u,cy+end,cz+v))
                else: ring.append((cx+end,cy+u,cz+v))
            rings.append(ring)
        c0=(cx,cy,cz-h/2) if axis=='z' else ((cx,cy-h/2,cz) if axis=='y' else (cx-h/2,cy,cz))
        c1=(cx,cy,cz+h/2) if axis=='z' else ((cx,cy+h/2,cz) if axis=='y' else (cx+h/2,cy,cz))
        for i in range(seg):
            j=(i+1)%seg
            self.quad(rings[0][i],rings[0][j],rings[1][j],rings[1][i])
            self.tri(c0,rings[0][j],rings[0][i]); self.tri(c1,rings[1][i],rings[1][j])
    def wheel(self,cx,cy,cz,dia,width):
        self.cylinder(cx,cy,cz,dia/2,width,axis='y',seg=36)
        self.cylinder(cx,cy,cz,dia*0.28,width-2,axis='y',seg=24)  # hub
        for k in range(5):  # simple original spoke bars
            self.box(cx,cy,cz,dia*0.78,width-4,18,ry=k*36)
    def write_stl(self,path,name="mino"):
        os.makedirs(os.path.dirname(os.path.abspath(path)),exist_ok=True)
        def normal(a,b,c):
            u=[b[i]-a[i] for i in range(3)]; v=[c[i]-a[i] for i in range(3)]
            n=(u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0])
            l=math.sqrt(sum(x*x for x in n)) or 1.0
            return tuple(x/l for x in n)
        with open(path,'wb') as f:
            hdr=(name+" original parametric Mino CAD, units mm").encode()[:80].ljust(80,b' ')
            f.write(hdr); f.write(struct.pack('<I',len(self.tris)))
            for a,b,c in self.tris:
                f.write(struct.pack('<3f',*normal(a,b,c)))
                for p in (a,b,c): f.write(struct.pack('<3f',*p))
                f.write(struct.pack('<H',0))
        xs=[p[0] for t in self.tris for p in t]; ys=[p[1] for t in self.tris for p in t]; zs=[p[2] for t in self.tris for p in t]
        print(f"{path}: {len(self.tris)} tris  bbox X {min(xs):.0f}..{max(xs):.0f}  Y {min(ys):.0f}..{max(ys):.0f}  Z {min(zs):.0f}..{max(zs):.0f} mm")


def pod():
    m=Mesh(); L,W=2600,1400
    m.box(0,0,240,L-220,W-180,120)
    m.tapered_box(0,0,300,1350,L-120,W-80,L-420,W-300)
    m.tapered_box(0,0,1350,1870,1650,1080,1250,820)
    for s in (-1,1):
        for x in (-875,875): m.wheel(x,s*(W/2-95),280,560,190)
        m.box(-120,s*(W/2-24),940,980,20,520)
    m.cylinder(420,0,1940,260,70)
    for a in (45,135,225,315):
        import math; m.cylinder(420+330*math.cos(math.radians(a)),330*math.sin(math.radians(a)),1920,55,110)
    m.box(L/2-30,0,610,26,820,70)
    m.box(1287,0,430,26,900,150); m.box(-1287,0,430,26,900,150); return m
if __name__=="__main__":
    here=os.path.dirname(os.path.abspath(__file__))
    pod().write_stl(os.path.join(here,"stl","mino_v0_passenger_pod.stl"),"mino_v0_passenger_pod")
