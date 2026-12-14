import VersoBlog
import Website.Categories

open Verso Genre Blog
open Lean (Html)

private def truncOct : Html := .raw r#"<div id="trunc-oct" style="width:100%;max-width:500px;height:400px;margin:auto;cursor:grab"></div>
<script type="importmap">
{"imports":{"three":"https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.module.js",
 "three/addons/":"https://cdn.jsdelivr.net/npm/three@0.160.0/examples/jsm/"}}
</script>
<script type="module">
import * as THREE from 'three';
import {STLLoader} from 'three/addons/loaders/STLLoader.js';
import {OrbitControls} from 'three/addons/controls/OrbitControls.js';
const el = document.getElementById('trunc-oct');
const scene = new THREE.Scene();
const cam = new THREE.PerspectiveCamera(40, el.clientWidth / el.clientHeight, 0.1, 1000);
const r = new THREE.WebGLRenderer({antialias: true, alpha: true});
r.setPixelRatio(window.devicePixelRatio);
r.setSize(el.clientWidth, el.clientHeight);
el.appendChild(r.domElement);
scene.add(new THREE.HemisphereLight(0xffffff, 0x444444, 1.5));
const sun = new THREE.DirectionalLight(0xffffff, 1.5);
cam.add(sun); sun.position.set(1, 1, 2); scene.add(cam);
new STLLoader().load('stl/truncated_octahedron.stl', g => {
  g.center(); g.computeBoundingSphere();
  const mesh = new THREE.Mesh(g, new THREE.MeshStandardMaterial({color: 0xff4f00, roughness: 0.6, flatShading: true, transparent: true, opacity: 0.45, depthWrite: false, side: THREE.DoubleSide}));
  mesh.add(new THREE.LineSegments(new THREE.EdgesGeometry(g), new THREE.LineBasicMaterial({color: 0x000000})));
  scene.add(mesh);
  cam.position.set(1, 0.8, 1.5).setLength(g.boundingSphere.radius * 3.2);
});
const ctl = new OrbitControls(cam, r.domElement);
ctl.enableDamping = true; ctl.autoRotate = true; ctl.enablePan = false;
r.setAnimationLoop(() => { ctl.update(); r.render(scene, cam); });
new ResizeObserver(() => {
  cam.aspect = el.clientWidth / el.clientHeight; cam.updateProjectionMatrix();
  r.setSize(el.clientWidth, el.clientHeight);
}).observe(el);
</script>"#

private def truncOctNet : Html := .raw r#"<p><img src="img/shapes_truncoct_net.webp"
alt="Truncated Octahedron net, by Tilman Piesk (Wikipedia)" width="400" /></p>"#

private def br : Html := .raw "<br/>"

#doc (Post) "How I (Used To) Make Shapes" =>
%%%
authors := ["Markus de Medeiros"]
date := {year := 2026, month := 12, day := 13}
categories := [Website.Cat.shapes]
%%%

In my free time, I enjoy creating brass sculptures of convex polyhedra.
I can't exactly recall why I started doing this, nor have I met anyone else who does this hobby, but it's a fun little craft that can be accomplished with only basic tools.

These days I've been working on improving my shapecraft using my not-so-recently acquired 3D printer.
Luckily, I took some photos of the last shape I built in the old style, intending to write this post.
Below are my memories of how I built it.

![Family photo of my old shapes](img/shapes_family_photo.jpg)

# Building a Shape

The shapes I enjoy making are the [Archimedean](https://en.wikipedia.org/wiki/Archimedean_solid) and [Catalan](https://en.wikipedia.org/wiki/Catalan_solid) solids.
These polyhedra are documented extensively on Wikipedia; each page has its net, a 3D model, and, most importantly, the shape's dihedral (face-to-face) angles.

Today, I'll be building a [truncated octahedron](https://en.wikipedia.org/wiki/Truncated_octahedron).


:::blob truncOct
:::

I start by looking at the net on Wikipedia.
The net lets me plan out how I'm going to construct it, and make sure I have enough wire on hand.


:::blob truncOctNet
:::

The aim of the game when building brass polyhedra is maximizing your accuracy (so it isn't lumpy) and minimizing the internal tension you add when your accuracy falls short (so it doesn't explode).
The more polygons get built on top of each other, the harder this gets.

I find that a good strategy is to build one main "ring" of the polyhedron, and then add geometry on either side of it.
For the truncated octahedron that ring is the main horizontal one in the net, consisting of four hexagons and two squares.
I'll build this ring in two halves and then connect them together, to keep positioning errors from compounding on each other.
Since the main ring is more than half of the edges, this lets me do the majority of the work with 2D objects that are easy to position against each other, leaving only 10 edges left to deal with in 3D.

# Tools

![My tools](img/shapes_tools.jpg)

- Pinecil soldering iron
- Solder + flux: Leaded is easier, but I later switched to unleaded
- Copper soldering wick
- Protractor
- Soldering cleaning station
- Isopropyl alcohol and steel wool, for cleaning
- Tape, for fixturing
- Many kinds of tweezers and pliers
- Flush cutters
- Helping hands
- Brass wire, 0.5mm
- Not pictured: ruler, or other flat metal surface, to tape wire onto

You don't need all of these.
When I started, I didn't have a protractor, and I made angles by drawing right triangles on graph paper.
This works for simple angles, but it'll only take you so far.
The shapes I build all have uniform side lengths, but more complex shapes would need some good way to measure lengths too.

# Building Up Polygons

To make the main ring, we'll bend out four hexagons and two squares, each missing a side, so they link up in sequence.

One advantage of this is that only bent corners will need to have other geometry soldered onto them, meaning we won't have to de- and re-solder anything.
Generally speaking, if you can avoid soldering a joint more than once, you should.
Re-soldering means making sure everything is held in place (desoldering a vertex and seeing the shape explode into pieces is the worst feeling) and there lies the road to lumpy polyhedra.
This is also one of the reasons we can't just cut out thirty-six 1in lengths of wire and solder them up: there would be too much to hold when re-soldering the vertices, and the resulting joints would be way too fragile.

In total we need two 3in lengths and four 5in lengths of wire for the main ring.

![The brass stock for the main net](img/shapes_wires.jpg)

Typically, I draw out the shape I want to bend the wire into on my graph paper.
I try to make the bend 1mm or so shy of the 1in markings on the stock to account for the slop in how the wire bends, and it usually takes a couple passes before I get the wire to match the figure on paper.

![A bent square](img/shapes_square.jpg)

Something to watch out for is keeping the polygon you're bending super flat.
Remember: the brass wire we're working with is only half a millimeter in diameter, so small inaccuracies are visible and large inaccuracies can scrap the part.
By laying the shape on a flat reference surface (here, the back of my protractor) you can identify the most out-of-plane joints and try to fix them.

![The twist in the square is evident when lying on a flat surface](img/shapes_twist.jpg)

Here are all of the brass pieces we will need for the truncated octahedron.

![All the bent wire for the shape](img/shapes_all_bends.jpg)

The last step I'll do before moving on is to pre-emptively tin each joint in the shape.
While this is generally inadvisable for soldering electronics, it's super hard to get solder to stick to brass, and I've found that tinning up front saves the most hassle later on.

![Tinning the vertices](img/shapes_tinned.jpg)


# Building the Main Ring

Now the real fun begins.
I sure hope you have been working accurately so far.

It's important that the main ring polygons be soldered as close to the dihedral angles as possible.
To do this, align your helping hands such that one polygon can rotate while still forming vertices with the other.
For example, in the image below, the left hand is holding a square by the edge which is going to get soldered to a hexagon, which is being held on the right.
Keeping the hexagon fixed, the square can rotate to any angle, and wherever it lands it is in position to be soldered (the same cannot be said for the hexagon).
Lining my protractor up against the two edges that are being clamped I can position the square to sit at a 125 degree angle, and carefully solder it in place.

![Proper positioning for the main ring polygons](img/shapes_fixture_rotate_angle.jpg)

The 109 degree hexagon is attached in a similar manner, and I run this whole thing back to get two halves of the main ring.
The same fixturing technique can be used to get the main ring soldered together accurately.
In the image below, the left hand is holding one half of the main ring in place, and the right hand is holding the half that can rotate.
Close it up like a book, and solder it in place.

![The two halves of the main ring, in fixture](img/shapes_two_halves.jpg)

At this point, if things don't line up exactly, the ring can be tweaked slightly into place without adding much lumpiness to the shape.
Though I'm sure your shape lines up perfectly, right?


![The main ring, soldered together](img/shapes_main_ring.jpg)


# Finishing the Additional Geometry

Now, we move from the structured and planned segment of the sculpture to the freeform jazz mode.
Generally speaking, I try to add on the extra geometry in the shape using as many bent pieces as possible, and in chunks that are planar to as much existing geometry as I can.
Here, that means adding a 3in piece to complete a hexagon, then two 1in lengths to finish off one side of the shape.

I fixtured the hexagon using a flat surface (my ruler).
I'll often resort to taping things to the ruler with Scotch tape so that they don't move around while soldering, though I didn't end up having to do that here.

![The next hexagon, fixtured](img/shapes_next_hex.jpg)

This leaves only the two 1in segments on each half, and indeed, each of them connects only between two vertices that have not been soldered yet, so I don't need to undo any of the joints I've already done!
Major win for planning, but you probably won't be so lucky, so you should be ready to improvise.

It's probably alright if the skew in your part means you have to cut some lengths a little shorter, or if you have to desolder a vertex and bend some edge so that it lines up.
Try to avoid having many ends meet at one vertex, because it makes the solder come out all ugly and the joint will be weak.
I found that it's best when a joint consists of one bent wire, with the rest of the edges as butt joints.
All of the joints in this shape are of that type.

Don't chase perfection.
I've found that once you've made a mistake, you can pretty much only move it around.
If you're anything like me, the shame of creating such an anti-platonic realization of your shape will scar your heart forever, but you can rest easy knowing that only you and I will ever notice (and I promise not to bring it up).

![The full shape, at last!](img/shapes_truncoct.jpg)

# Postprocessing

I clean up my shapes by rinsing off all of the extra soldering flux in an isopropyl alcohol bath, and then giving everything a polish with 000 steel wool.
Be careful with this, especially if you've used leaded solder, and clean your workstation afterwards.
I find that the shapes look much better after this polishing step, and they feel better in hand without the sticky flux residue everywhere.

![Polishing the shape](img/shapes_polished.jpg)

Congratulations on your new shape!
If you were the right mix of diligent and lucky, you should have a pretty regular-looking shape that you can take cool pictures of.


I like looking at the shadows they make, or their different profiles, or just rolling one around in my hands and pondering my orb.

:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::
:::blob br
:::

# ...


:::blob br
:::
:::blob br
:::


\*cough\*

:::blob br
:::

...

:::blob br
:::
:::blob br
:::

\*a piece of paper scrapes across a desk, brass scraps clatter into the garbage can\*

:::blob br
:::
:::blob br
:::

Hm? You're still here?

# I... uh...

You what?

# I feel wrong?

Uh oh.

Did you stare at your shape too long?
Do you see the joints that just don't line up right?
Did you build two shapes that should fit together exactly and realize they don't?
Are you scarred by the memories of soldering and desoldering your shape together, and go to sleep every night wondering if the potential energy you crammed into it is about to make its presence known?

Does the mixture of lead and OCD in your brain leave you knowing that there must be a better way?

Join me in the madhouse.
To be continued.

![A 3D printed jig with a brass icosahedron inside](img/shapes_modern.jpg)
