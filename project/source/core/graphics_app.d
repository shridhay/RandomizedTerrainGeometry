/// The main graphics application with the main graphics loop.
module graphics_app;
import std.stdio, std.string;
import core;
import linear;
import platform;
import graphics_window;

/// The main graphics application.
class GraphicsApp{
		bool mGameIsRunning		= true;
		
		// Window for the graphics application
		GraphicsWindow mWindow;
		// Scene
		SceneTree mSceneTree;
		// Camera
		Camera mCamera;
		// Renderer
		Renderer mRenderer;	
		// Note: For future, you can use for post rendering effects on the renderer
    //		PostRenderDraw mPostRenderer;

		/// Setup OpenGL and any libraries
		this(string title, int width, int height, int major_ogl_version, int minor_ogl_version){
				// Create a window
				mWindow = new OpenGLWindow(title, major_ogl_version, minor_ogl_version);
				// Create a renderer
        // NOTE: For now, our renderer will draw into the default renderbuffer (so 'null' for final pamater.
				mRenderer = new Renderer(mWindow,width,height, null);
        // NOTE: In future, you can create a custom render target to draw to as follows.
				//       mRenderer = new Renderer(mWindow,640,480, new RenderTarget(640,480));
				// Handle effects for the renderer
        // mPostRenderer = new PostRenderDraw("screen","./pipelines/screen/"); 

				// Create a camera
				mCamera = new Camera();
				// Create (or load) a Scene Tree
				mSceneTree = new SceneTree("root");
		}

		/// Destructor
		~this(){
		}

		/// Handle input
		void Input(){
		}

		/// A helper function to setup a scene.
		/// NOTE: In the future this can use a configuration file to otherwise make our graphics applications
		///       data-driven.
		void SetupScene(){
		}

		/// Update gamestate
		void Update(){
		}

		/// Render our scene by traversing the scene tree from a specific viewpoint
		void Render(){
		}

		/// Process 1 frame
		void AdvanceFrame(){
				Input();
				Update();
				Render();

				SDL_Delay(16);	// NOTE: This is a simple way to cap framerate at 60 FPS,
												// 		   you might be inclined to improve things a bit.
		}

		/// Main application loop
		void Loop(){
				// Setup the graphics scene
				SetupScene();

				// Lock mouse to center of screen
				// This will help us get a continuous rotation.
				// NOTE: On occasion folks on virtual machine or WSL may not have this work,
				//       so you'll have to compute the 'diff' and reposition the mouse yourself.
				SDL_WarpMouseInWindow(mWindow.mWindow,640/2,320/2);

				// Run the graphics application loop
				while(mGameIsRunning){
						AdvanceFrame();
				}
		}
}

