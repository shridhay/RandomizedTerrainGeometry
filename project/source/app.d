import std.stdio;
import core, linear, platform;
import std.conv;
import std.string;
import std.array;
import std.algorithm;
import std.random;
import bindbc.sdl;
import bindbc.opengl;
import std.file;
import std.typecons;
import std.getopt;
import core.stdc.stdlib;
import std.range;

class MyGraphicsApp : GraphicsApp{

  int mHeight, mWidth;
  bool mRenderWireframe = false;
  string str;
  RenderTarget rendertarget;
  PostRenderDraw mPostRenderer;
  
  // Derived class destructor, generally will always call the base class constructor in this setup to
  // help initialize SDL, OpenGL, etc.
  this(string title, int width, int height, int major_ogl_version, int minor_ogl_version, string mystr){
    str = mystr;
    mHeight = height;
    mWidth = width;
    super(title, width, height, major_ogl_version, minor_ogl_version);
  }

  override void SetupScene(){
    mPostRenderer = new PostRenderDraw("screen", "./pipelines/" ~ str ~ "/");
    rendertarget = new RenderTarget(mWidth, mHeight);
    mRenderer.mRenderTarget = rendertarget;

    // Create some nodes to attach to the SceneTree
    // Geometry Data
    GLfloat[] vertexData = [
      -0.5f,  -0.5f, 0.0f, 	// Left vertex position
      1.0f,   0.0f, 0.0f, 	// color
      0.5f,  -0.5f, 0.0f,  	// right vertex position
      0.0f,   1.0f, 0.0f,  	// color
      0.0f,   0.5f, 0.0f,  	// Top vertex position
      0.0f,   0.0f, 1.0f,  	// color
      ];

    // Create a pipeline and associate it with a material
    // that can be attached to meshes.
    Pipeline basicPipeline = new Pipeline("basic","./pipelines/basic/vert.glsl","./pipelines/basic/frag.glsl");
    IMaterial basicMaterial = new BasicMaterial("basic");

    // Create an object and add it to our scene tree
    ISurface triangle = new SurfaceTriangle(vertexData); 
    MeshNode  m        = new MeshNode("triangle", triangle, basicMaterial);
    mSceneTree.GetRootNode().AddChildSceneNode(m);

    // Add three uniforms to the basic material.
    // The 4th parameter is set to the pointer where the value will be updated each frame.
    // Becauses the model matrix will be different among models, then we will just leave
    // this null for now.
    basicMaterial.AddUniform(new Uniform("uModel", "mat4", null));
    basicMaterial.AddUniform(new Uniform("uView", "mat4", mCamera.mViewMatrix.DataPtr()));
    basicMaterial.AddUniform(new Uniform("uProjection", "mat4", mCamera.mProjectionMatrix.DataPtr()));

    // Create a second object
    GLfloat[] vertexData2 =
      [
      -0.5f,  -0.5f, 0.0f, 	// Left vertex position
      0.0f, 0.0f,						  // vertex texture(vt) coordinate
      0.5f,  -0.5f, 0.0f,  	// right vertex position
      1.0f, 0.0f,						  // vertex texture(vt) coordinate
      0.0f,   0.5f, 0.0f,  	// Top vertex position
      0.5f, 1.0f,						  // vertex texture(vt) coordinate
      ];

    Pipeline texturePipeline = new Pipeline("multiTexturePipeline","./pipelines/multitexture2/basic.vert","./pipelines/multitexture2/basic.frag");
    IMaterial multiTextureMaterial = new MultiTextureMaterial("multiTexturePipeline","./assets/sand.ppm","./assets/grass.ppm","./assets/dirt.ppm","./assets/snow.ppm");
    multiTextureMaterial.AddUniform(new Uniform("sampler1", 0));
    multiTextureMaterial.AddUniform(new Uniform("sampler2", 1));
    multiTextureMaterial.AddUniform(new Uniform("sampler3", 2));
    multiTextureMaterial.AddUniform(new Uniform("sampler4", 3));

    multiTextureMaterial.AddUniform(new Uniform("uModel", "mat4", null));
    multiTextureMaterial.AddUniform(new Uniform("uView", "mat4", mCamera.mViewMatrix.DataPtr()));
    multiTextureMaterial.AddUniform(new Uniform("uProjection", "mat4", mCamera.mProjectionMatrix.DataPtr()));

    ISurface terrain = new SurfaceTerrain(256, 256, "./assets/heightmap256.ppm"); 
    MeshNode m2      = new MeshNode("terrain", terrain, multiTextureMaterial);
    mSceneTree.GetRootNode().AddChildSceneNode(m2);
  }
  
  override void Input(){
    // Store an SDL Event
    SDL_Event event;
    while(SDL_PollEvent(&event)){
      if(event.type == SDL_EVENT_QUIT){
        writeln("Exit event triggered (probably clicked 'x' at top of the window)");
        mGameIsRunning = false;
      }
      if(event.type == SDL_EVENT_KEY_DOWN){
        if(event.key.key== SDLK_ESCAPE){
          writeln("Pressed escape key and now exiting...");
          mGameIsRunning = false;
        } else if(event.key.key == SDLK_TAB){
          mRenderWireframe = !mRenderWireframe;
        } else if(event.key.key == SDLK_DOWN){
          mCamera.MoveBackward();
        } else if(event.key.key == SDLK_UP){
          mCamera.MoveForward();
        } else if(event.key.key == SDLK_LEFT){
          mCamera.MoveLeft();
        } else if(event.key.key == SDLK_RIGHT){
          mCamera.MoveRight();
        } else if(event.key.key == SDLK_W || event.key.key == SDLK_A){
          mCamera.MoveUp();
        } else if(event.key.key == SDLK_S || event.key.key == SDLK_Z){
          mCamera.MoveDown();
        }
        writeln("Camera Position: ", mCamera.mEyePosition);
      }
    }

    // Retrieve the mouse position
    float mouseX, mouseY;
    SDL_GetMouseState(&mouseX, &mouseY);
    mCamera.MouseLook(mouseX, mouseY);
  }

  override void Update(){
    // A rotation value that 'updates' every frame to give some animation in our scene
    static float yRotation = 0.0f; yRotation += 0.01f;

    // Update our first object
    MeshNode m = cast(MeshNode)mSceneTree.FindNode("triangle");
    m.mModelMatrix = MakeMatrix4Translation(vec3(0.0f, 0.0f, -1.0f));
    m.mModelMatrix = m.mModelMatrix * MakeMatrix4RotationY(yRotation);

    // Update our second object
    MeshNode m2 = cast(MeshNode)mSceneTree.FindNode("terrain");
    m2.mModelMatrix = MakeMatrix4Translation(vec3(-64,-80.0f,-64.0f));
    //				m2.mModelMatrix = m2.mModelMatrix * MatrixMakeScale(vec3(10.0f, 10.0f, 10.0f));
    //				m2.mModelMatrix = m2.mModelMatrix * MatrixMakeXRotation(90.0.ToRadians);
  }
 
  override void Render(){
    if(mRenderWireframe){
      glPolygonMode(GL_FRONT_AND_BACK, GL_LINE); 
    } else {
      glPolygonMode(GL_FRONT_AND_BACK, GL_FILL); 
    }
    rendertarget.Bind();
    mRenderer.Render(mSceneTree, mCamera);
    mPostRenderer.PostRender(mRenderer);
  }
}

/// Program entry point 
/// NOTE: When debugging, this is '_Dmain'
void main(string[] args){
  if (args.length == 2){
    GraphicsApp app = new MyGraphicsApp("dlang - OpenGL 4.6 PSET template", 640, 480, 4, 6, args[1]);
    app.Loop();
  } else {
    GraphicsApp app = new MyGraphicsApp("dlang - OpenGL 4.6 PSET template", 640, 480, 4, 6, "screen");
    app.Loop();
  }
}
