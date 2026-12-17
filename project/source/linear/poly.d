module poly;
import std.stdio, std.math, std.conv, std.typecons, std.traits, std.random, std.complex;
import vec, utility, mat;

class Poly(T=float, size_t N=0){
    T[N+1] coeffs = 0;
    T[N] zeros = 0;
    uint degrees = N + 1;
    uint num_zeros = N;
    this(T[N+1] arr){
        assert(arr.length == N + 1);
        assert(coeffs.length == arr.length);
        for (uint i = 0; i < N + 1; i++) coeffs[i] == arr[i];
    }
    this(T[N+1] arr, T[N] vals){
        assert(arr.length == N + 1);
        assert(coeffs.length == arr.length);
        for (uint i = 0; i < N + 1; i++) coeffs[i] == arr[i];
        for (uint i = 0; i < N; i++) zeros[i] = vals[i];
    }
    float eval(float x=0.0){
        float sum = 0;
        for(uint i = 0; i < N + 1; i++) sum = sum + (coeffs[i] * pow(x, N - i));
        return sum;
    }
    void set(T[N+1] arr){ 
        assert(coeffs.length == arr.length);
        assert(arr.length == N + 1);
        for (uint i = 0; i < coeffs.length; i++) coeffs[i] == arr[i];
    }
    void derivate(){
        
    }
    void antiderivate(){
        
    }
    string to_string(){        
        
    }
    void calculate_zeros(){

        if(N == 0){
            
        } else if (N == 1){
            
        } else if (N == 2){
            
        } else if (N == 3){

        } else if (N == 4){

        } else {

        }

        return;
    }

} 