// A material that allows for multiple textures 
module multitexturematerial;

import pipeline, materials, texture;
import bindbc.opengl;

/// Represents a material with multiple textures
class MultiTextureMaterial : IMaterial{
    Texture mTexture1;
    Texture mTexture2;
    Texture mTexture3;
    Texture mTexture4;

    /// Construct a new material for a pipeline, and load a texture for that pipeline
    this(string pipelineName, 
            string textureFileName1, 
            string textureFileName2,
            string textureFileName3,
            string textureFileName4,
        ){
        /// delegate to the base constructor to do initialization
        super(pipelineName);
        mTexture1 = new Texture(textureFileName1, 256, 256);
        mTexture2 = new Texture(textureFileName2, 256, 256);
        mTexture3 = new Texture(textureFileName3, 256, 256);
        mTexture4 = new Texture(textureFileName4, 256, 256);
    }

    /// TextureMaterial.Update()
    override void Update(){
        // Set our active Shader graphics pipeline 
        PipelineUse(mPipelineName);

        // Set any uniforms for our mesh if they exist in the shader
        if("sampler1" in mUniformMap){
            glBindTexture(GL_TEXTURE_2D, mTexture1.mTextureID);
            glBindTextureUnit(0, mTexture1.mTextureID);
            mUniformMap["sampler1"].Set(0);
        }
        if("sampler2" in mUniformMap){
            glBindTexture(GL_TEXTURE_2D, mTexture2.mTextureID);
			glBindTextureUnit(1, mTexture2.mTextureID);
            mUniformMap["sampler2"].Set(1);
        }
        if("sampler3" in mUniformMap){
            glBindTexture(GL_TEXTURE_2D,mTexture3.mTextureID);
			glBindTextureUnit(2,mTexture3.mTextureID);
            mUniformMap["sampler3"].Set(2);
        }
        if("sampler4" in mUniformMap){
            glBindTexture(GL_TEXTURE_2D,mTexture4.mTextureID);
			glBindTextureUnit(3,mTexture4.mTextureID);
            mUniformMap["sampler4"].Set(3);
        }
    }
}
