# Terrain 

> Please Ignore README.md

# Resources to help

Some additional resources to help you through this PSET. 

| SDL related links                                    | Description                       |
| --------------------------------------------------    | --------------------------------- |
| [SDL API Wiki](https://wiki.libsdl.org/APIByCategory) | Useful guide to all things SDL3   |
| [My SDL 3 Youtube Playlist](https://www.youtube.com/playlist?list=PLvv0ScY6vfd-RZSmGbLkZvkgec6lJ0BfX) | Examples in C++, but useful for any language with SDL  |
| [My SDL 3 Youtube Playlist with the D Language](https://www.youtube.com/playlist?list=PLvv0ScY6vfd-5hY-sFyttTjfuUxG5c7OA) | D language specific SDL 3 videos  |
| [Lazy Foo](http://lazyfoo.net/tutorials/SDL/) | Great page with written tutorials for learning SDL. Helpful setup tutorials for each platform. |

| OpenGL related links                                | Description                       |
| --------------------------------------------------  | --------------------------------- |
| [My D language with OpenGL 4.5/4.6 Playlist](https://www.youtube.com/playlist?list=PLvv0ScY6vfd_uRahx3RDJ000mLhQPE40h) | Video series for the most modern OpenGL |
| [My C++ OpenGL Youtube Series](https://www.youtube.com/playlist?list=PLvv0ScY6vfd9zlZkIIqGDeG5TUWswkMox) | Useful for understanding various OpenGL, graphics, and math concepts. I show all lines of code. |
| [docs.gl](http://docs.gl)                           | Excellent documentation to search for OpenGL commands with examples and description of function parameters   |
| [learnopengl.com](https://learnopengl.com)          | OpenGL 3.3+ related tutorial and main free written resource for the course   |

| PSET related links | Description                       |
| --------------------------------------------------  | --------------------------------- |
| [https://learnopengl.com/Guest-Articles/2021/Tessellation/Height-map](https://learnopengl.com/Guest-Articles/2021/Tessellation/Height-map) | Helpful tutorial on heightmaps in OpenGL |
| [https://www.youtube.com/watch?v=jAgy8rcZyZU](https://www.youtube.com/watch?v=jAgy8rcZyZU) | Helpful video tutorial for creating terrains |

# Description

Today we are going to extend our graphics framework by implementing a multitextured terrain. This PSET will allow for a little bit of creativity in that your overall objective is to create a scene that looks something like below.

Note: You are welcome to use the provided abstraction, or build off of your own for this PSET.

<img src="./media/world.gif" width="400px" alt="Terrain">

In order to move about the world the camera has been setup with:
- <kbd>a</kbd> to move up
- <kbd>z</kbd> to move down
- Arrowkeys to move left, right, forward, and backward
- A mouselook to perform some rotation
- <kbd>tab</kbd> will switch into wireframe mode.

## Task 1 - Multitextured terrain 

This PSET consists of 3 main parts:

1. Generating a grid of points and setting the heights based on a heightmap (in terraingeometry.d).
2. Rendering the terrain using triangle strips (in terraingeometry.d)
3. Writing a glsl shader for otherwise handling the 4 or more textures (in /pipelines/multitexture/frag.glsl)

## What you'll be doing

1. For the terrain generation
    - The first step is to observe a new corresponding 'SurfaceTerrain' has been created in the source/geometry/terraingeometry.d file.
    - This will extend the type of geometry (another ISurface) that we can create. 
    - The 'MakeTerrain' member function is a provided abstraction to otherwise help you do 3 things:
        - Make the grid of points(i.e. a vertex with positions and uv coordinates)
        - Load a heightmap file and set the heights of each point.
        - Setup the indices for an index buffer.
2. For rendering the terrain, we must use triangle strips for full credit for the terraingeometry.d 'Render' function.
    - In this case, we will want to render a GL_TRIANGLE_STRIP, and otherwise make use of an index buffer alongside our vertex buffer.
    - Thus, you should glDrawElements in 'Render', using triangle strips. Likely you will want a 'loop' that does this for each triangle strip in your terrain.
3. For the shader
    - The first step is to observe a new corresponding 'MultiTextureMaterial' in the source/materials/multitexturematerial folder.
    	- This will extend the 'materials' such that we can add a new type of material to add to a MeshNode.
        	- multitexturematerial.d has been created for you.
    - You will then need to update the TODOs in the corresponding shader in:
        - pipelines/multitexture/basic.frag and pipelines/multitexture/basic.vert

## Project Organization

You will again observe that we are extending and building on our previous framework. You are welcome to modify the framework in any way that you like, but otherwise I have provided it as a skeleton for you to work with. If you find it easier to build from scratch, that is also fine, but you might want to consider bringing in your camera from a previous PSET and/or the math library so you can move around to debug.

I would **strongly recommend** reading / watching the 'PSET related links' for other help on otherwise understanding terrain rendering.

### How we will run your program

For this PSET we will run:

1. `dub` (and expect to see a multitextured terrain)

## PSET Suggestions and Strategies 

### Debugging

- If you do not see anything on your screen, consider using wireframe, or otherwise drawing the points only (GL_POINTS) for the rendering mode.
- If you don't see anything, this is a good PSET to try to capture a frame with renderdoc so you can trace the event browser and see what the function calls are.

# Submission/Deliverables

### Submission

- Commit all of your files to github, including any additional files you create.
- Do not commit any binary files unless told to do so (i.e. the executable that you run does not need to be committed).
- Do not commit any 'data' files generated when executing a binary.

### Deliverables

- Commit your source code to this repository with your changes.
	- We should be able to execute your program by running `dub test` or `dub test --compiler=ldc2` or `dub test --compiler=gdc-12`
  - (No need to ever commit binary/executable files to the repository)

# Going Further

What is that, you finished Early? Did you enjoy this PSET? Here are some (optional) ways to further this PSET.

- You can build on top of this PSET such that you otherwise add as many functions as you like.
- Consider adding more textures, or even adding lighting (which we will talk about soon).
    - You may for instance consider generating normals for your triangle strip.

# F.A.Q. (Instructor Anticipated Questions)

* Q: Can I change things about this library?
  * A: Sure.
* Q: My terrain does not look exactly like yours
  * A: It's possible you are not blending the different textures at the same heights -- that's fine as long as I can see all 4 of them.
  * A: You can be a bit creative here otherwise -- just make sure we can see four (or more) different textures, and feel free to replace the images in assets with your own ppm's if you choose.

# Found a bug?

If you found a mistake (big or small, including spelling mistakes) in this lab, kindly send me an e-mail. It is not seen as nitpicky, but appreciated! (Or rather, future generations of students will appreciate it!)

- Fun fact: The famous computer scientist Donald Knuth would pay folks one $2.56 for errors in his published works. [[source](https://en.wikipedia.org/wiki/Knuth_reward_check)]
- Unfortunately, there is no monetary reward in this course :)
