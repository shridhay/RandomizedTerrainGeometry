module activationsreal;

import std.math, std.mathspecial, std.numeric, std.algorithm, std.conv, std.random;

real heaviside(real x){
    if(x < 0){
        return 0;
    } else if(x > 0){
        return 1;
    } else {
        return 0.5;
    }
}

real sign(real x){
    if(x < 0){
        return -1;
    } else if(x > 0){
        return 1;
    } else {
        return 0;
    }
}

real piecewise(real x){
    if (x >= 0.5){
        return 1;
    } else if (x <= -0.5){
        return 0;
    } else {
        return x + 0.5;
    }
}

real binary(real x){
    if (x > 0){
        return 1;
    } else if (x < 0){
        return 0;
    } else {
        return 0.5;
    }
}

real linear(real x){
    return x;
}

real arctan(real x){
    return atan(x);
}

real logistic(real x){
    return (1 / (1 + exp(-x)));
}

real sigmoid(real x){
    return (1 / (1 + exp(-x)));
}

real hardsigmoid(real x){
    if (x >= 3){
        return x;
    } else if(x <= -3){
        return 0;
    } else {
        return ((x / 6) + (1 / 2));
    }
}

real ReLU(real x){
    return max(0, x);
}

real leakyReLU(real x){
    return max(0.01 * x, x);
}

real leakyReLUdeg(real x, real deg = 1.0){
    return max(pow(0.1, deg) * x, x);
}

real tanhfn(real x){
    return tanh(x);
}

real hardtanh(real x, real a, real b){
    if(x >= a){
        return a;
    } else if (x <= b){
        return b;
    } else {
        return x;
    }
}   

real tanhshrink(real x){
    return x - tanh(x);
}

real softshrink(real x, real lambda){
    if (x > lambda){
        return x - lambda;
    } else if (x < -lambda){
        return x + lambda;
    } else {
        return 0;
    }
}

real hardshrink(real x, real lambda){
    if (x > lambda){
        return x;
    } else if (x < -lambda){
        return x;
    } else {
        return 0;
    }
}

real GELUapprox(real x){
    return ((x / 2) * (1 + tanh(sqrt(2 / PI)) * (x + (0.044715 * x * x * x))));
}

real GELUexact(real x){
    return (x * (1/2) * (1 + erf(x / SQRT2)));
}

real PReLU(real x, real alpha){
    if(x > 0){
        return x;
    } else {
        return alpha * x;
    }
}

real ELU(real x){
    if(x > 0){
        return x;
    } else {
        return exp(x) - 1;
    }
}

real ELUalpha(real x, real alpha){
    if (x > 0){
        return x;
    } else {
        return alpha * ((x * exp(x)) - 1);
    }
}

real swish(real x){
    return (x / (1 + exp(-x)));
}

real hardswish(real x){
    if(x <= -3){
        return 0;
    } else if (x >= 3){
        return x;
    } else {
        return ((x * (x + 3)) / 6);
    }
}

real SELU(real x, real alpha, real beta){
    return alpha * (max(0, x) + min(0, beta * (exp(x) - 1)));
}

real softplus(real x){
    return log(1 + exp(x));
}

real softPlusbeta(real x, real beta){
    return (1 / beta) * log(1 + exp(beta * x));
}

real softsign(real x){
    return (x / (1 + abs(x)));
}

real mish(real x, real beta){
    return x * tanh((1 / beta) * log(1 + exp(beta * x)));
}

real RReLU(real x, real l, real u){
    assert(l <= u);
    if (x >= 0){
        return x;
    }
    auto rng = Random(unpredictableSeed);
    real a = uniform(l, u);
    return a * x;
}
