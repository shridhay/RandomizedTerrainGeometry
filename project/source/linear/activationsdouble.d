module activationsdouble;

import std.math, std.mathspecial, std.numeric, std.algorithm, std.conv, std.random;

double heaviside(double x){
    if(x < 0){
        return 0;
    } else if(x > 0){
        return 1;
    } else {
        return 0.5;
    }
}

double sign(double x){
    if(x < 0){
        return -1;
    } else if(x > 0){
        return 1;
    } else {
        return 0;
    }
}

double piecewise(double x){
    if (x >= 0.5){
        return 1;
    } else if (x <= -0.5){
        return 0;
    } else {
        return x + 0.5;
    }
}

double binary(double x){
    if (x > 0){
        return 1;
    } else if (x < 0){
        return 0;
    } else {
        return 0.5;
    }
}

double linear(double x){
    return x;
}

double arctan(double x){
    return atan(x);
}

double logistic(double x){
    return (1 / (1 + exp(-x)));
}

double sigmoid(double x){
    return (1 / (1 + exp(-x)));
}

double hardsigmoid(double x){
    if (x >= 3){
        return x;
    } else if(x <= -3){
        return 0;
    } else {
        return ((x / 6) + (1 / 2));
    }
}

double ReLU(double x){
    return max(0, x);
}

double leakyReLU(double x){
    return max(0.01 * x, x);
}

double leakyReLUdeg(double x, double deg = 1.0){
    return max(pow(0.1, deg) * x, x);
}

double tanhfn(double x){
    return tanh(x);
}

double hardtanh(double x, double a, double b){
    if(x >= a){
        return a;
    } else if (x <= b){
        return b;
    } else {
        return x;
    }
}   

double tanhshrink(double x){
    return x - tanh(x);
}

double softshrink(double x, double lambda){
    if (x > lambda){
        return x - lambda;
    } else if (x < -lambda){
        return x + lambda;
    } else {
        return 0;
    }
}

double hardshrink(double x, double lambda){
    if (x > lambda){
        return x;
    } else if (x < -lambda){
        return x;
    } else {
        return 0;
    }
}

double GELUapprox(double x){
    return ((x / 2) * (1 + tanh(sqrt(2 / PI)) * (x + (0.044715 * x * x * x))));
}

double GELUexact(double x){
    return (x * (1/2) * (1 + erf(x / SQRT2)));
}

double PReLU(double x, double alpha){
    if(x > 0){
        return x;
    } else {
        return alpha * x;
    }
}

double ELU(double x){
    if(x > 0){
        return x;
    } else {
        return exp(x) - 1;
    }
}

double ELUalpha(double x, double alpha){
    if (x > 0){
        return x;
    } else {
        return alpha * ((x * exp(x)) - 1);
    }
}

double swish(double x){
    return (x / (1 + exp(-x)));
}

double hardswish(double x){
    if(x <= -3){
        return 0;
    } else if (x >= 3){
        return x;
    } else {
        return ((x * (x + 3)) / 6);
    }
}

double SELU(double x, double alpha, double beta){
    return alpha * (max(0, x) + min(0, beta * (exp(x) - 1)));
}

double softplus(double x){
    return log(1 + exp(x));
}

double softPlusbeta(double x, double beta){
    return (1 / beta) * log(1 + exp(beta * x));
}

double softsign(double x){
    return (x / (1 + abs(x)));
}

double mish(double x, double beta){
    return x * tanh((1 / beta) * log(1 + exp(beta * x)));
}

double RReLU(double x, double l, double u){
    assert(l <= u);
    if (x >= 0){
        return x;
    }
    auto rng = Random(unpredictableSeed);
    double a = uniform(l, u);
    return a * x;
}
