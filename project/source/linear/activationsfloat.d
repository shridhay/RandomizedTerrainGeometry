module activationsfloat;

import std.math, std.mathspecial, std.numeric, std.algorithm, std.conv, std.random;
 
float heaviside(float x){
    if(x < 0){
        return 0;
    } else if(x > 0){
        return 1;
    } else {
        return 0.5;
    }
}

float sign(float x){
    if(x < 0){
        return -1;
    } else if(x > 0){
        return 1;
    } else {
        return 0;
    }
}

float piecewise(float x){
    if (x >= 0.5){
        return 1;
    } else if (x <= -0.5){
        return 0;
    } else {
        return x + 0.5;
    }
}

float binary(float x){
    if (x > 0){
        return 1;
    } else if (x < 0){
        return 0;
    } else {
        return 0.5;
    }
}

float linear(float x){
    return x;
}

float arctan(float x){
    return atan(x);
}

float logistic(float x){
    return (1 / (1 + exp(-x)));
}

float sigmoid(float x){
    return (1 / (1 + exp(-x)));
}

float hardsigmoid(float x){
    if (x >= 3){
        return x;
    } else if(x <= -3){
        return 0;
    } else {
        return ((x / 6) + (1 / 2));
    }
}

float ReLU(float x){
    return max(0, x);
}

float leakyReLU(float x){
    return max(0.01 * x, x);
}

float leakyReLUdeg(float x, float deg = 2.0){
    return max(pow(0.1, deg) * x, x);
}

float tanhfn(float x){
    return tanh(x);
}

float hardtanh(float x, float a, float b){
    if(x >= a){
        return a;
    } else if (x <= b){
        return b;
    } else {
        return x;
    }
}   

float tanhshrink(float x){
    return x - tanh(x);
}

float softshrink(float x, float lambda){
    if (x > lambda){
        return x - lambda;
    } else if (x < -lambda){
        return x + lambda;
    } else {
        return 0;
    }
}

float hardshrink(float x, float lambda){
    if (x > lambda){
        return x;
    } else if (x < -lambda){
        return x;
    } else {
        return 0;
    }
}

float GELUapprox(float x){
    return ((x / 2) * (1 + tanh(sqrt(2 / PI)) * (x + (0.044715 * x * x * x))));
}

float GELUexact(float x){
    return (x * (1/2) * (1 + erf(x / SQRT2)));
}

float PReLU(float x, float alpha){
    if(x > 0){
        return x;
    } else {
        return alpha * x;
    }
}

float ELU(float x){
    if(x > 0){
        return x;
    } else {
        return exp(x) - 1;
    }
}

float ELUalpha(float x, float alpha){
    if (x > 0){
        return x;
    } else {
        return alpha * ((x * exp(x)) - 1);
    }
}

float swish(float x){
    return (x / (1 + exp(-x)));
}

float hardswish(float x){
    if(x <= -3){
        return 0;
    } else if (x >= 3){
        return x;
    } else {
        return ((x * (x + 3)) / 6);
    }
}

float SELU(float x, float alpha, float beta){
    return alpha * (max(0, x) + min(0, beta * (exp(x) - 1)));
}

float softplus(float x){
    return log(1 + exp(x));
}

float softPlusbeta(float x, float beta){
    return (1 / beta) * log(1 + exp(beta * x));
}

float softsign(float x){
    return (x / (1 + abs(x)));
}

float mish(float x, float beta){
    return x * tanh((1 / beta) * log(1 + exp(beta * x)));
}

float RReLU(float x, float l, float u){
    assert(l <= u);
    if (x >= 0){
        return x;
    }
    auto rng = Random(unpredictableSeed);
    float a = uniform(l, u);
    return a * x;
}
