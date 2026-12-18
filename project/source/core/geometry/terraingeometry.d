/// Create a triangle strip for terrain
module terraingeometry;
import bindbc.opengl;
import std.stdio;
import geometry;
import core;
import error;
import linear;
import std.conv;
import std.random;
import dtmc;
import ctmc;

/// Geometry stores all of the vertices and/or indices for a 3D object.
/// Geometry also has the responsibility of setting up the 'attributes'
class SurfaceTerrain: ISurface{
    GLuint mVBO;
    GLuint mIBO;

    VertexFormat3F3F[] mVertices;
    GLuint[] mIndices;
    size_t mTriangles;

    uint mXDimensions;
    uint mZDimensions;

    MinstdRand0 rng;

    /// Constructor to make a new terrain.
    /// filename - heightmap filename
    this(uint xDim, uint zDim, string heightmap_file){
        mXDimensions = xDim;
        mZDimensions = zDim;
        rng = MinstdRand0(unpredictableSeed);
        MakeTerrain(xDim, zDim, heightmap_file);
    }

    /// Render our geometry
    // NOTE: It can be handy with terrains to draw them in wireframe
    //       mode to otherwise debug them.
    // NOTE: It can be handy with terrains to draw as 'points' to make sure
    //  		 the 'grid' is otherwise generated correctly if you have trouble
    // 			 with indexing.
    override void Render(){
        // Bind to our geometry that we want to draw
        glBindVertexArray(mVAO);
        // Call our draw call
        uint triangleStrips = mZDimensions - 1;
        uint vertsPerStrip = mXDimensions * 2;

        // TODO glDrawElements(GL_TRIANGLE_STRIP, ....)
        // I got this code from the Module 12 Slides on Terrain.

        for (uint i = 0; i < triangleStrips; i++){
            glDrawElements(GL_TRIANGLE_STRIP, vertsPerStrip, GL_UNSIGNED_INT, cast(GLvoid*)(GLuint.sizeof * (i * vertsPerStrip)));
        }
    }

    /// Setup MeshNode as a Triangle
    void MakeTerrain(uint xDim, uint zDim, string heightmap_file){
        // Create a grid of vertices
        // Important to keep track of how we generate grid.
        // We iterate trough 'x' on inner loop, so we produce
        // 'rows' across first.
        PPM heights;
        ubyte[] height_values = heights.LoadPPMImage(heightmap_file);

        DTMC!(GLfloat, 4, 256, 256) mc = new DTMC!(GLfloat, 4, 256, 256)([
                [0.1, 0.3, 0.5, 0.1],
                [0.4, 0.3, 0.2, 0.1],
                [0.2, 0.3, 0.1, 0.4],
                [0.1, 0.2, 0.3, 0.4]
        ]);

        // DTMC!(GLfloat, 4, 256, 256) mc = new DTMC!(GLfloat, 4, 256, 256)();

        // CTMC!(GLfloat, 4, 256, 256) mc = new CTMC!(GLfloat, 4, 256, 256)([
        //         [-3, 1, 1, 1],
        //         [1, -3, 1, 1],
        //         [1, 1, -3, 1],
        //         [1, 1, 1, -3]
        // ]);

        //CTMC!(GLfloat, 4, 256, 256) mc = new CTMC!(GLfloat, 4, 256, 256)();

        // I got this code from the following video: https://www.youtube.com/watch?v=jAgy8rcZyZU on Terrain Rendering from OGLDEV.
        for(uint z = 0; z < zDim; z++){
            for(uint x = 0; x < xDim; x++){
                // Add vertices in a grid
                GLfloat u = to!float(x)/to!float(xDim);
                GLfloat v = to!float(z)/to!float(zDim);
                GLfloat height = to!GLfloat(height_values[(z * xDim * 3) + (x * 3)]);
                mVertices ~= VertexFormat3F3F([to!GLfloat(x), height, to!GLfloat(z)], [u, v, mc.get(z, x)]); 
                // TODO
                // mVertices ~= VertexFormat3F2F([0.0,0.0,0.0],[0.0,0.0]);
            }
        }

        // Connect the grid of vertices with indices
        // I got this code from the following video: https://www.youtube.com/watch?v=jAgy8rcZyZU on Terrain Rendering from OGLDEV.
        for(uint z = 0; z < zDim-1; z++){
            for(uint x = 0; x < xDim; x++){               
                // uint topLeft = ((z + 1) * xDim) + x;
                // uint topRight = ((z + 1) * xDim) + (x + 1);
                // uint bottomLeft = (z * xDim) + x;
                // uint bottomRight = (z * xDim) + (x + 1);
                // mIndices ~= bottomLeft;
                // mIndices ~= topLeft;
                // mIndices ~= topRight;
                // mIndices ~= bottomLeft;
                // mIndices ~= topRight;
                // mIndices ~= bottomRight;
                // TODO  
                int index1 = z * xDim + x; // CHANGE ME
                int index2 = (z + 1) * xDim + x; // CHANGE ME
                mIndices ~= index1; 	
                mIndices ~= index2; 	
            }
        }

        // Vertex Arrays Object (VAO) Setup
        glCreateVertexArrays(1, &mVAO);

        // Vertex Buffer Object (VBO) creation
        glCreateBuffers(1, &mVBO);
        glNamedBufferStorage(mVBO, mVertices.length * VertexFormat3F3F.sizeof, mVertices.ptr, 0);
        // Associate VBO with VAO
        glVertexArrayVertexBuffer(mVAO, 0, mVBO, 0, GLfloat.sizeof*6); 

        // Element Buffer Object (IBO) (a.k.a. Index Buffer Object (IBO))
        glCreateBuffers(1, &mIBO);
        // Create storage for the Element Buffer Object
        glNamedBufferStorage(mIBO, mIndices.length * GLuint.sizeof, mIndices.ptr, 0);
        // Associate Index buffer with the VAO
        glVertexArrayElementBuffer(mVAO, mIBO);
    
        glEnableVertexArrayAttrib(mVAO, 0);
        glEnableVertexArrayAttrib(mVAO, 1);
        // Associate VAO attribute
        glVertexArrayAttribBinding(mVAO, 0, 0);
        glVertexArrayAttribBinding(mVAO, 1, 0);

        // Set up each attribute
        // Attribute #1
        glVertexArrayAttribFormat(mVAO, 0, 3, GL_FLOAT, GL_FALSE, cast(GLvoid*)0);
        // Set up texture attribute 
        // Attribute #2
        glVertexArrayAttribFormat(mVAO, 1, 3, GL_FLOAT, GL_FALSE, cast(GLvoid*)(GLfloat.sizeof*3));
    }
}
