// https://proxyroot.com/union-find-overview/

module dsu;

import std.stdio, std.math, std.conv, std.typecons, std.traits, std.random;

struct DSU {

    ulong[] parent, rank; 
    ulong distinct;

    this(ulong size){
        this.distinct = size;
        for(ulong i = 0; i < size; i++){
            this.parent ~= i;
            this.rank ~= 0;
        }
    }

    ulong find(ulong x){
        if (this.parent[x] != x){
            return this.parent[x] = find(this.parent[x]);
        }
        return this.parent[x];
    }

    ulong get_parent(ulong x){
        if (this.parent[x] != x){
            return this.parent[x] = find(this.parent[x]);
        }
        return this.parent[x];
    }

    ulong get_distinct(){
        return this.distinct;
    }

    bool join(ulong x, ulong y){
        ulong rootX = find(x);
        ulong rootY = find(y);
        if (rootX == rootY){
            return false;
        }
        if (this.rank[rootX] < this.rank[rootY]){
            this.parent[rootX] = rootY;
        } else if (this.rank[rootX] > this.rank[rootY]){
            this.parent[rootY] = rootX;
        } else {
            this.parent[rootY] = rootX;
            this.rank[rootX] = this.rank[rootX] + 1;
        }
        this.distinct = this.distinct - 1;
        return true;
    }

    bool isConnected(ulong x, ulong y){
        return find(x) == find(y);
    }
}
