# Original SynapseOS TOC meshes. No third-party model input.
$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$out=Join-Path $root 'addons/core/models'
New-Item -ItemType Directory -Force $out|Out-Null
if (-not ("SynapseTocModels" -as [type])) { Add-Type -TypeDefinition @"
using System;using System.IO;using System.Text;using System.Collections.Generic;
public class SynapseTocModels {
 class Face { public int[] p;public int n;public string tex;public bool screen; }
 class Mesh {
 public List<float[]> p=new List<float[]>();public List<float[]> n=new List<float[]>();public List<Face> f=new List<Face>();
 public void Quad(int[] pts,float[] normal,string tex,bool screen=false){int ni=n.Count;n.Add(normal);f.Add(new Face{p=pts,n=ni,tex=tex,screen=screen});}
 public void Box(float x,float y,float z,float w,float d,float h,string tex){int b=p.Count;float a=w/2,c=d/2,e=h/2;
 foreach(var v in new float[][]{new float[]{-a,-c,-e},new float[]{a,-c,-e},new float[]{a,c,-e},new float[]{-a,c,-e},new float[]{-a,-c,e},new float[]{a,-c,e},new float[]{a,c,e},new float[]{-a,c,e}})p.Add(new float[]{x+v[0],y+v[1],z+v[2]});
 int[][] fs={new int[]{0,3,2,1},new int[]{4,5,6,7},new int[]{0,1,5,4},new int[]{3,7,6,2},new int[]{0,4,7,3},new int[]{1,2,6,5}};
 float[][] ns={new float[]{0,0,-1},new float[]{0,0,1},new float[]{0,-1,0},new float[]{0,1,0},new float[]{-1,0,0},new float[]{1,0,0}};
 for(int i=0;i<6;i++){int[] ids=new int[4];for(int j=0;j<4;j++)ids[j]=b+fs[i][j];Quad(ids,ns[i],tex);}}
 public void Screen(float w,float h,float y,float z){int b=p.Count;p.Add(new float[]{-w/2,y,z-h/2});p.Add(new float[]{-w/2,y,z+h/2});p.Add(new float[]{w/2,y,z+h/2});p.Add(new float[]{w/2,y,z-h/2});Quad(new int[]{b,b+1,b+2,b+3},new float[]{0,1,0},Dark,true);}
 }
 static string Dark="#(argb,8,8,3)color(0.008,0.022,0.03,1)";
 static string Body="#(argb,8,8,3)color(0.055,0.065,0.07,1)";
 static string Trim="#(argb,8,8,3)color(0.18,0.21,0.22,1)";
 static string Accent="#(argb,8,8,3)color(0.02,0.55,0.62,1)";
 static void Z(BinaryWriter b,string s){b.Write(Encoding.ASCII.GetBytes(s));b.Write((byte)0);}
 static void Tag(BinaryWriter b,string name,byte[] data){b.Write((byte)1);Z(b,name);b.Write((uint)data.Length);b.Write(data);}
 static void Lod(BinaryWriter b,Mesh m,float resolution,bool geometry){b.Write(Encoding.ASCII.GetBytes("P3DM"));b.Write((uint)28);b.Write((uint)256);b.Write((uint)m.p.Count);b.Write((uint)m.n.Count);b.Write((uint)m.f.Count);b.Write((uint)0);
 foreach(var p in m.p){foreach(var v in p)b.Write(v);b.Write((uint)0);}foreach(var n in m.n)foreach(var v in n)b.Write(v);
 foreach(var f in m.f){b.Write((uint)4);for(int i=0;i<4;i++){b.Write((uint)f.p[i]);b.Write((uint)f.n);b.Write((float)(i>=2?1:0));b.Write((float)(i==0||i==3?1:0));}b.Write((uint)0);Z(b,f.tex);Z(b,"");}
 b.Write(Encoding.ASCII.GetBytes("TAGG"));byte[] selection=new byte[m.p.Count+m.f.Count];
 if(geometry){for(int i=0;i<selection.Length;i++)selection[i]=1;Tag(b,"component01",selection);using(var ms=new MemoryStream()){using(var w=new BinaryWriter(ms)){for(int i=0;i<m.p.Count;i++)w.Write(40f/m.p.Count);Tag(b,"#Mass#",ms.ToArray());}}}
 else{for(int i=0;i<m.f.Count;i++)if(m.f[i].screen){selection[m.p.Count+i]=1;foreach(int p in m.f[i].p)selection[p]=1;}if(Array.Exists(selection,v=>v!=0))Tag(b,"screen",selection);}
 byte[] prop=new byte[128];Encoding.ASCII.GetBytes("autocenter").CopyTo(prop,0);Encoding.ASCII.GetBytes("0").CopyTo(prop,64);Tag(b,"#Property#",prop);Tag(b,"#EndOfFile#",new byte[0]);b.Write(resolution);}
 static void Save(string path,Mesh m){float[] min={float.MaxValue,float.MaxValue,float.MaxValue},max={float.MinValue,float.MinValue,float.MinValue};foreach(var p in m.p)for(int i=0;i<3;i++){min[i]=Math.Min(min[i],p[i]);max[i]=Math.Max(max[i],p[i]);}Mesh g=new Mesh();g.Box((min[0]+max[0])/2,(min[1]+max[1])/2,(min[2]+max[2])/2,max[0]-min[0],max[1]-min[1],max[2]-min[2],"");using(var b=new BinaryWriter(File.Create(path))){b.Write(Encoding.ASCII.GetBytes("MLOD"));b.Write((uint)257);b.Write((uint)2);Lod(b,m,1,false);Lod(b,g,1e13f,true);}}
 static void Monitor(Mesh m,float width,float height,float z){m.Box(0,0,z,width,0.07f,height,Body);m.Screen(width-0.045f,height-0.045f,0.036f,z);m.Box(0,0.039f,z-height/2+0.012f,width*0.18f,0.006f,0.006f,Accent);}
 public static void Build(string dir){
 Mesh desk=new Mesh();Monitor(desk,0.78f,0.46f,0.47f);desk.Box(0,-0.01f,0.18f,0.065f,0.065f,0.30f,Trim);desk.Box(0,-0.03f,0.025f,0.38f,0.24f,0.05f,Body);Save(Path.Combine(dir,"atlas_monitor.p3d"),desk);
 Mesh tripod=new Mesh();Monitor(tripod,1.4f,0.82f,1.55f);tripod.Box(0,-0.04f,0.60f,0.065f,0.07f,1.2f,Trim);tripod.Box(0,0,0.035f,1.10f,0.08f,0.07f,Body);tripod.Box(0,0,0.035f,0.08f,0.70f,0.07f,Body);Save(Path.Combine(dir,"atlas_tripod.p3d"),tripod);
 Mesh projection=new Mesh();projection.Box(0,0,1.65f,2.4f,0.04f,1.39f,Body);projection.Screen(2.32f,1.305f,0.021f,1.65f);projection.Box(0,-0.04f,0.9f,0.065f,0.08f,1.8f,Trim);projection.Box(0,0,0.035f,1.6f,0.09f,0.07f,Body);projection.Box(0,0,0.035f,0.09f,0.8f,0.07f,Body);Save(Path.Combine(dir,"atlas_projection_screen.p3d"),projection);
 Mesh pc=new Mesh();Monitor(pc,0.78f,0.46f,0.47f);pc.Box(0,-0.01f,0.18f,0.065f,0.065f,0.30f,Trim);pc.Box(0,-0.03f,0.025f,0.38f,0.24f,0.05f,Body);pc.Box(0,0.36f,0.028f,0.6f,0.18f,0.035f,Body);for(int r=0;r<4;r++)pc.Box(0,0.30f+r*0.035f,0.049f,0.53f,0.006f,0.004f,Trim);pc.Box(0.55f,-0.04f,0.24f,0.2f,0.4f,0.48f,Body);pc.Box(0.55f,0.163f,0.36f,0.15f,0.006f,0.012f,Accent);Save(Path.Combine(dir,"atlas_workstation.p3d"),pc);
 Mesh cam=new Mesh();cam.Box(0,0,0.21f,0.12f,0.22f,0.10f,Body);cam.Box(0,0.13f,0.21f,0.08f,0.055f,0.075f,Trim);cam.Box(0,0.16f,0.21f,0.055f,0.012f,0.055f,Dark);cam.Box(0,0,0.08f,0.025f,0.025f,0.16f,Trim);cam.Box(0,0,0.012f,0.16f,0.12f,0.024f,Body);cam.Box(-0.04f,0.113f,0.25f,0.012f,0.006f,0.006f,Accent);Save(Path.Combine(dir,"atlas_ip_camera.p3d"),cam);
 Mesh proj=new Mesh();proj.Box(0,0,0.12f,0.36f,0.3f,0.18f,Body);proj.Box(0.08f,0.17f,0.12f,0.10f,0.05f,0.10f,Trim);proj.Box(0.08f,0.20f,0.12f,0.075f,0.01f,0.075f,Dark);for(int i=0;i<4;i++)proj.Box((i%2==0?-1:1)*0.13f,(i<2?-1:1)*0.10f,0.018f,0.025f,0.025f,0.036f,Trim);Save(Path.Combine(dir,"atlas_projector.p3d"),proj);
 }
}
"@
}
[SynapseTocModels]::Build($out)
Write-Output "Built six original TOC model sources in $out"
