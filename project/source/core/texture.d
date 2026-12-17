/// Module to handle texture loading
module texture;

import core;
import platform;

/// Abstraction for generating an OpenGL texture on GPU memory from an image filename.
class Texture{
  GLuint mTextureID;

  GLuint GetTextureID() const {
			return mTextureID;
	}
  /// Create a new texture
  this(string filename, int width, int height){

    PPM ppm;
    glCreateTextures(GL_TEXTURE_2D,1,&mTextureID);
    ubyte[] image_data = ppm.LoadPPMImage(filename);
    // Setup storage for all levelso of a 2D texture
    glTextureStorage2D(mTextureID, 	// Texture name
        1, 			// Levels (1 level by default)
        GL_RGBA8,	// Internal format
        width,		// width
        height);	// Height
                  // Set the pixels in the allocated storage
    glTextureSubImage2D(mTextureID,
        0,// Base level data (0th detail or 'mip' level which is the base)
        0,				// x Offset
        0,				// y offset
        width,
        height,			
        GL_RGB,			 // format of the pixel data
        GL_UNSIGNED_BYTE,// type of 'pixel data'
        image_data.ptr); // pointer to data

    glGenerateTextureMipmap(mTextureID);

    glTextureParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER,GL_LINEAR_MIPMAP_LINEAR);	
    glTextureParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER,GL_LINEAR);	
    glTextureParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S,GL_REPEAT);	
    glTextureParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T,GL_REPEAT);	

    //		glTextureParameteri(mTextureID, GL_TEXTURE_MIN_FILTER,GL_LINEAR);	
    //		glTextureParameteri(mTextureID, GL_TEXTURE_MAG_FILTER,GL_LINEAR);	
    //		glTextureParameteri(mTextureID, GL_TEXTURE_WRAP_S,GL_CLAMP_TO_BORDER);	
    //		glTextureParameteri(mTextureID, GL_TEXTURE_WRAP_T,GL_CLAMP_TO_BORDER);	
  }

  		/// Allocate memory for a texture with either color or depth 
		this(int width, int height, bool bColor=true){
				if(bColor){
					CreateTextureRGB(width, height);	
				}else{
					CreateTextureDepth(width,height);
				}
		}

    		GLuint CreateTextureDepth(int width, int height){
				glGenTextures(1,&mTextureID);
				glBindTexture(GL_TEXTURE_2D, mTextureID);

				glTexImage2D(
								GL_TEXTURE_2D, 	 // 2D Texture
								0,							 // mimap level 0
								GL_DEPTH_COMPONENT, 				 // Internal format for OpenGL
								width,					 // width of incoming data
								height,					 // height of incoming data
								0,							 // border (must be 0)
								GL_DEPTH_COMPONENT,					 // image format
								GL_UNSIGNED_BYTE,// image data 
								null); // pixel array on CPU data

				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER,GL_LINEAR);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER,GL_LINEAR);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S,GL_CLAMP_TO_BORDER);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T,GL_CLAMP_TO_BORDER);	

				return mTextureID;
		}

		/// Creates an empty texture that can be populated with pixel data
		/// later on.
		/// Also useful if you will write to the texture in a framebuffer
		/// for instance.
		GLuint CreateTextureRGB(int width, int height){
				glGenTextures(1,&mTextureID);
				glBindTexture(GL_TEXTURE_2D, mTextureID);

				glTexImage2D(
								GL_TEXTURE_2D, 	 // 2D Texture
								0,							 // mimap level 0
								GL_RGB, 				 // Internal format for OpenGL
								width,					 // width of incoming data
								height,					 // height of incoming data
								0,							 // border (must be 0)
								GL_RGB,					 // image format
								GL_UNSIGNED_BYTE,// image data 
								null); // pixel array on CPU data

				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER,GL_LINEAR);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER,GL_LINEAR);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S,GL_CLAMP_TO_BORDER);	
				glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T,GL_CLAMP_TO_BORDER);	

				return mTextureID;
		}

}
