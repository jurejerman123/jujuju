︠e2d83184-805d-4848-aab9-f6c707e51bbc︠
# This worksheet was converted from a notebook running Jupyter kernel
# version sage-10.7.
︡b31aab3c-e915-4970-bde8-0868cc29c38e︡{"stdout": "", "done": true}︡
︠9e7d6e15-3fb4-4705-b21d-57cbf22232bd︠
# load previously generated graphs
import csv

def load_results(filename):
    results = []   # list of (Int(G), Radius)

    with open(filename, newline="") as f:
        reader = csv.DictReader(f)
        for row in reader:
            IntG   = int(row["Ind(G)"])
            Radius = int(row["Radius"])
            results.append((IntG, Radius))

    return results

n=18

results = load_results(f"C{n}.csv")

all_cubic  = load("C18_cubic_graphs_n10.sobj")
print("Load complete")
︡eb9f16b5-06c9-49d2-9328-372bc109cc79︡{"html": "<pre><span style=\"font-family:monospace;\">Load complete\n</span></pre>", "done": true}︡
︠5cc5d824-7e94-4676-8601-6bb71cfb98f0︠
def interval_index(G):
    V = G.vertices()  # dobimo vsa vozlišča
    Int_G = 0
    
    # Iteriramo cez  vse pare vozlisc {u, v}
    for u in V:
        for v in V:
            # Izognemo se dvojnemu stetju (u,v) in (v,u) in (u,u)!
            if u >= v:
                continue
            d_uv = G.distance(u, v)    # poiscemo razdaljo
            
            interval_size = 0   # stevec za |I(u,v)|
            
            for w in V:
                d_uw = G.distance(u, w)
                d_wv = G.distance(w, v)
                
                if d_uw + d_wv == d_uv:
                    interval_size += 1
            
            Int_G += (interval_size - 1)
            
    return Int_G
︡e5cdae76-3231-441e-9086-5e8e7bae9b7d︡{"stdout": "", "done": true}︡
︠93748a6a-ff61-4336-a733-5c034730aa4f︠
from sage.all import *

deg = 3
n = 14 

all_cubic = list(graphs.nauty_geng(f"{n} -c -d3 -D3"))

save(all_cubic, f"C{n}_cubic_graphs_n10.sobj")
print(f"File savedC{n}_cubic_graphs_n10.sobj")

results = []
for G in all_cubic:
    if G.order() == n and G.is_regular(3):  # Verify cubic
        func_val = interval_index(G)
        diam = G.diameter()
        results.append([func_val, diam])

num_graphs = len(results)
print(f"There are {num_graphs} non isomorphic cubic graphs on {n} vertices.")
print(f"Number of vertices: {n}")
print(f"Number of generated graphs: {num_graphs}")

Gpts = point(results, color = 'lightblue' , size=20)
labels = sum(
    text(str(i+1), (results[i][0], results[i][1]), color='black', fontsize=5)
    for i in range(len(results))
)

p = Gpts + labels
p.axes_labels(['Int(G)', 'diameter'])
p.show() 


#########################

# Plot points
#points = point(results, rgbcolor=(0,0,1), size=50, title=f"Cubic graphs on {n} vertices: Int(G) vs diameter")
#points.show()
︡99cd95c4-78a5-440c-b0b3-d0ec053f7de7︡{"html": "<pre><span style=\"font-family:monospace;\">File savedC14_cubic_graphs_n10.sobj\n</span></pre><br/><pre><span style=\"font-family:monospace;\">There are 509 non isomorphic cubic graphs on 14 vertices.\nNumber of vertices: 14\nNumber of generated graphs: 509\n</span></pre>", "done": true}︡
︠aa641f1e-7700-4b02-8f34-00aa4c95801bi︠
%md
**N = 4**

Obstaja en neizomorfen kubičen gaf G na 4 vozliščih.

Int\(G\) = 6, radij grafa je 1.

Int\(pot4\) = 10.

**N = 6**

Obstajata dva neizomorfna kubična gafa na 6 vozliščih.

Oba imasta radij 2, Int\(G\) grafov je 27 in 33. Večji Int\(G\) ima graf, ki je bipartiten in ima večji Aut\(G\).

Int\(pot6\) = 35.

**N = 8**

Obstaja 5 neizomorfnih kubičnih gafov G na 8 vozliščih.

Dva grafa imasta radij 2, prvi ima Int\(G\) = 49, drugi pa Int\(G\) = 52.

Trije graf imajo radij 3. Int\(G\) pa 58, 68 in 76.

Edini največji Int\(G\) ima edini bipartitni graf, ki ima tudi največji Aut\(G\). 

Ostali grafi niso bipartitni in imajo večji Int\(G\) pri večjem Aut\(G\).

In imajo pri istem diametru večji Int\(G\) in Aut\(G\).

**N = 10**

Obstaja 19 neizomorfnih gafov na 10 vozliščih. Dva sta bipartitna, vsi ostali pa ne.

Int\(pot10\) = 165.

Graf z najmanjšim Int\(G\) ima največji Aut\(G\) in hkrati najmanši radij.

Edini, najvišji radij 5, ima graf z najvišjim Int\(G\). 

Večina \(80%\) grafov ima radij 3.

**N = 12**

Obstaja 85 neizomorfnih grafov na 12 vozliščih.

Int\(pot12\) = 286.

Radij grafov sega od 3 pa do 6. Večina ima radij ali 3 ali 4. Od 85 grafov imata dva radij 6, pet jih ima radij 5.

Skoraj noben graf ni bipartiten.

Int\(G\) pada, ko pada tudi radij.

Pri n=12 ima bipartitnost večji vpil kot globina grafa. 

**N =14**

Obstaja 509 neizomorfnih grafov na 14 vozliščih.

Int\(pot14\) =
︡3f989334-2604-4ece-8aa4-c0291b2f9816︡{"md": "**N = 4**\n\nObstaja en neizomorfen kubi\u010den gaf G na 4 vozli\u0161\u010dih.\n\nInt\\(G\\) = 6, radij grafa je 1.\n\nInt\\(pot4\\) = 10.\n\n**N = 6**\n\nObstajata dva neizomorfna kubi\u010dna gafa na 6 vozli\u0161\u010dih.\n\nOba imasta radij 2, Int\\(G\\) grafov je 27 in 33. Ve\u010dji Int\\(G\\) ima graf, ki je bipartiten in ima ve\u010dji Aut\\(G\\).\n\nInt\\(pot6\\) = 35.\n\n**N = 8**\n\nObstaja 5 neizomorfnih kubi\u010dnih gafov G na 8 vozli\u0161\u010dih.\n\nDva grafa imasta radij 2, prvi ima Int\\(G\\) = 49, drugi pa Int\\(G\\) = 52.\n\nTrije graf imajo radij 3. Int\\(G\\) pa 58, 68 in 76.\n\nEdini najve\u010dji Int\\(G\\) ima edini bipartitni graf, ki ima tudi najve\u010dji Aut\\(G\\). \n\nOstali grafi niso bipartitni in imajo ve\u010dji Int\\(G\\) pri ve\u010djem Aut\\(G\\).\n\nIn imajo pri istem diametru ve\u010dji Int\\(G\\) in Aut\\(G\\).\n\n**N = 10**\n\nObstaja 19 neizomorfnih gafov na 10 vozli\u0161\u010dih. Dva sta bipartitna, vsi ostali pa ne.\n\nInt\\(pot10\\) = 165.\n\nGraf z najmanj\u0161im Int\\(G\\) ima najve\u010dji Aut\\(G\\) in hkrati najman\u0161i radij.\n\nEdini, najvi\u0161ji radij 5, ima graf z najvi\u0161jim Int\\(G\\). \n\nVe\u010dina \\(80%\\) grafov ima radij 3.\n\n**N = 12**\n\nObstaja 85 neizomorfnih grafov na 12 vozli\u0161\u010dih.\n\nInt\\(pot12\\) = 286.\n\nRadij grafov sega od 3 pa do 6. Ve\u010dina ima radij ali 3 ali 4. Od 85 grafov imata dva radij 6, pet jih ima radij 5.\n\nSkoraj noben graf ni bipartiten.\n\nInt\\(G\\) pada, ko pada tudi radij.\n\nPri n=12 ima bipartitnost ve\u010dji vpil kot globina grafa. \n\n**N =14**\n\nObstaja 509 neizomorfnih grafov na 14 vozli\u0161\u010dih.\n\nInt\\(pot14\\) =", "done": true}︡
︠a2539176-1030-4c5f-8776-61aa121cee00︠
m = len(all_cubic)                # number of graphs

rows = []
for i, G in enumerate(all_cubic):
    if i < len(results):
        interval, radius = results[i]
    else:
        interval, radius = "?", "??"

    # per‑graph size; kept constant
    P = G.plot(graph_border=False,
               vertex_size=200)   # adjust once for readability [web:11]

    lbl = text(f"Ind: {i+1}  Int(G): {interval}  Radius: {radius}",
               (0, -0.3), fontsize=10)

    rows.append(P + lbl)

GA = graphics_array(rows, nrows=m, ncols=1)

# overall figure height grows with m
base_height = 3                   # height per graph+label row
GA.save(f"C{n}_all_graphs.pdf",
        axes=False,
        figsize=[8, base_height*m])   # e.g. 5 graphs → height 15 [web:23][web:60]
print(f"File C{n}_all_graphs.pdf generated")
︡dc33bbb4-ce2a-47f8-aa0b-e48d953139b3︡{"html": "<pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">---------------------------------------------------------------------------</span></span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>                                 Traceback (most recent call last)</span></pre><br/><pre><span style=\"font-family:monospace;\">Cell <span style=\"color: #00aa00\">In[4], line 1</span>\n<span style=\"color: #00aa00\">----&gt; 1</span> m <span style=\"color: #626262\">=</span> <span style=\"color: #008700\">len</span>(<span style=\"background-color: #aa5500\">all_cubic</span>)                <span style=\"font-style: italic; color: #5f8787\"># number of graphs</span>\n<span style=\"font-weight: bold; color: #00aa00\">      3</span> rows <span style=\"color: #626262\">=</span> []\n<span style=\"font-weight: bold; color: #00aa00\">      4</span> <span style=\"font-weight: bold; color: #008700\">for</span> i, G <span style=\"font-weight: bold; color: #af00ff\">in</span> <span style=\"color: #008700\">enumerate</span>(all_cubic):\n</span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>: name 'all_cubic' is not defined</span></pre>", "done": true}︡
︠74c3e3d6-cf51-450c-9df6-84a97db3f25f︠
# Choose a file name; it will appear in the same directory as your worksheet/notebook
import csv  

filename = f"C{n}.csv"

with open(filename, "w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["I","Ind(G)","Radius"])
    # If A is a Sage/Python list of lists or a Sage matrix, this works:
    i=1
    for row in results:
        writer.writerow([i]+list(row))
        i +=1

print("Saved to", filename)
︡f9a73894-a5c5-43f9-b653-a13b846240aa︡{"html": "<pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">---------------------------------------------------------------------------</span></span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>                                 Traceback (most recent call last)</span></pre><br/><pre><span style=\"font-family:monospace;\">Cell <span style=\"color: #00aa00\">In[3], line 11</span>\n<span style=\"font-weight: bold; color: #00aa00\">      9</span> <span style=\"font-style: italic; color: #5f8787\"># If A is a Sage/Python list of lists or a Sage matrix, this works:</span>\n<span style=\"font-weight: bold; color: #00aa00\">     10</span> i<span style=\"color: #626262\">=</span>Integer(<span style=\"color: #626262\">1</span>)\n<span style=\"color: #00aa00\">---&gt; 11</span> <span style=\"font-weight: bold; color: #008700\">for</span> row <span style=\"font-weight: bold; color: #af00ff\">in</span> <span style=\"background-color: #aa5500\">results</span>:\n<span style=\"font-weight: bold; color: #00aa00\">     12</span>     writer<span style=\"color: #626262\">.</span>writerow([i]<span style=\"color: #626262\">+</span><span style=\"color: #008700\">list</span>(row))\n<span style=\"font-weight: bold; color: #00aa00\">     13</span>     i <span style=\"color: #626262\">+</span><span style=\"color: #626262\">=</span>Integer(<span style=\"color: #626262\">1</span>)\n</span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>: name 'results' is not defined</span></pre>", "done": true}︡
︠1e4c980d-4ee6-4b41-9683-d868ce31bdcc︠
vert = interval_index(graphs.PathGraph(n))
print(f"Int(PathGraph({n}) = {vert}.")
︡ce67e344-83ad-4d9d-b0b2-7b4d9e63e8c2︡{"html": "<pre><span style=\"font-family:monospace;\">Int(PathGraph(12) = 286.\n</span></pre>", "done": true}︡
︠b522eab6-950e-467b-9c5a-e1e103489fcd︠
#ni treba pognati
print(n)
ind  = 19
ind = ind-1
print(results[ind])
all_cubic[ind].plot().show()
︡f318e801-519b-4a5a-9ae0-1178d8456cda︡{"html": "<pre><span style=\"font-family:monospace;\">10\n[97, 3]\n</span></pre>", "done": true}︡
︠df3f4b4c-73e0-4ef5-8a4a-3958b86a68f4︠
from itertools import combinations

########################################
# 1) Interval-based indices
########################################

def interval_size(G, u, v):
    du = G.distances(source=u)
    dv = G.distances(source=v)
    d_uv = du[v]
    return sum(1 for w in G.vertices() if du[w] + dv[w] == d_uv)

def Int_index(G):
    dist = G.distance_all_pairs()   # dict-of-dicts
    V = G.vertices()
    s = 0
    for u, v in combinations(V, 2):
        d_uv = dist[u][v]
        # count vertices on some shortest u-v path
        cnt = sum(1 for w in V if dist[u][w] + dist[w][v] == d_uv)
        s += cnt - 1
    return s

def wiener_index(G):
    dist = G.distance_all_pairs()
    return sum(dist[u][v] for u, v in combinations(G.vertices(), 2))

########################################
# 2) Graph classification / properties
########################################

def graph_data(G, graph_id):
    IntG = Int_index(G)
    WG   = wiener_index(G)

    return {
        "id": graph_id,
        "n": G.order(),
        "m": G.size(),
        "planar": G.is_planar(),
        "bipartite": G.is_bipartite(),
        "bridgeless": (G.edge_connectivity() >= 2),
        "girth": G.girth(),
        "diameter": G.diameter(),
        "edge_connectivity": G.edge_connectivity(),
        "vertex_connectivity": G.vertex_connectivity(),
        "automorphism_group_order": G.automorphism_group().order(),
        "chromatic_index": G.chromatic_index(),
        "Int(G)": IntG,
        "Wiener(G)": WG,
        "Int(G)-Wiener(G)": IntG - WG
    }

########################################
# 3) Generate cubic graphs
########################################

graphs_n = all_cubic


########################################
# 4) Write CSV
########################################

output_file = f"C{n}_cubic_graphs.csv"

with open(output_file, "w", newline="") as f:
    writer = None

    for i, G in enumerate(graphs_n):
        row = graph_data(G, i)

        if writer is None:
            # first row = column names
            writer = csv.DictWriter(f, fieldnames=row.keys())
            writer.writeheader()

        writer.writerow(row)

print(f"CSV written to {output_file}")
︡759d62e0-002f-46e8-8514-95e16ef2abc2︡{"html": "<pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">---------------------------------------------------------------------------</span></span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>                                 Traceback (most recent call last)</span></pre><br/><pre><span style=\"font-family:monospace;\">Cell <span style=\"color: #00aa00\">In[5], line 58</span>\n<span style=\"font-weight: bold; color: #00aa00\">     36</span>     <span style=\"font-weight: bold; color: #008700\">return</span> {\n<span style=\"font-weight: bold; color: #00aa00\">     37</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">id</span><span style=\"color: #af0000\">\"</span>: graph_id,\n<span style=\"font-weight: bold; color: #00aa00\">     38</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">n</span><span style=\"color: #af0000\">\"</span>: G<span style=\"color: #626262\">.</span>order(),\n<span style=\"color: #00aa00\">   (...)</span>\n<span style=\"font-weight: bold; color: #00aa00\">     51</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">Int(G)-Wiener(G)</span><span style=\"color: #af0000\">\"</span>: IntG <span style=\"color: #626262\">-</span> WG\n<span style=\"font-weight: bold; color: #00aa00\">     52</span>     }\n<span style=\"font-weight: bold; color: #00aa00\">     54</span> <span style=\"font-style: italic; color: #5f8787\">########################################</span>\n<span style=\"font-weight: bold; color: #00aa00\">     55</span> <span style=\"font-style: italic; color: #5f8787\"># 3) Generate cubic graphs</span>\n<span style=\"font-weight: bold; color: #00aa00\">     56</span> <span style=\"font-style: italic; color: #5f8787\">########################################</span>\n<span style=\"color: #00aa00\">---&gt; 58</span> graphs_n <span style=\"color: #626262\">=</span> <span style=\"background-color: #aa5500\">all_cubic</span>\n<span style=\"font-weight: bold; color: #00aa00\">     61</span> <span style=\"font-style: italic; color: #5f8787\">########################################</span>\n<span style=\"font-weight: bold; color: #00aa00\">     62</span> <span style=\"font-style: italic; color: #5f8787\"># 4) Write CSV</span>\n<span style=\"font-weight: bold; color: #00aa00\">     63</span> <span style=\"font-style: italic; color: #5f8787\">########################################</span>\n<span style=\"font-weight: bold; color: #00aa00\">     65</span> output_file <span style=\"color: #626262\">=</span> <span style=\"color: #af0000\">f</span><span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">C</span><span style=\"font-weight: bold; color: #af5f87\">{</span>n<span style=\"font-weight: bold; color: #af5f87\">}</span><span style=\"color: #af0000\">_cubic_graphs.csv</span><span style=\"color: #af0000\">\"</span>\n</span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">NameError</span>: name 'all_cubic' is not defined</span></pre>", "done": true}︡
︠8cac2862-fd32-4a11-b222-e3689700b2c8︠
#From these results you can already justify the statement:
#For cubic graphs, the interval index Int(G) is overwhelmingly determined by global distance structure (Wiener index), while classical structural properties (planarity, girth, connectivity, coloring) have negligible explanatory power.
#That is a nontrivial structural insight, and it aligns perfectly with metric graph theory.
#
# However: 
# The key issue: target leakage 
# We are predicting Int(G), and feature list includes:
#Wiener(G)
#Int(G)-Wiener(G)
#But mathematically:
#Int(G)=Wiener(G)+(Int(G)−Wiener(G))
#So the model is being given two parts whose sum is exactly the target.
#Consequence
#This is perfect information leakage.
#The Random Forest is not “discovering” a relationship — it is simply recombining components of provided Int(G) .
#R² ≈ 1
#huge importance for Wiener(G) and Int(G)-Wiener(G)
#everything else being negligible

import csv
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
from sklearn.inspection import permutation_importance

def load_xy_from_csv(filename, target_col="Int(G)", drop_cols=("id",)):
    with open(filename, newline="") as f:
        reader = csv.DictReader(f)
        cols = reader.fieldnames
        if cols is None:
            raise ValueError("CSV has no header row.")

        drop = set(drop_cols)
        if target_col not in cols:
            raise KeyError(f"Target column '{target_col}' not found. Available: {cols}")

        feature_names = [c for c in cols if (c != target_col and c not in drop)]

        X_rows, y = [], []
        for row in reader:
            y.append(float(row[target_col]))
            feat = []
            for c in feature_names:
                val = row[c]
                if val in ("True", "False"):
                    feat.append(1.0 if val == "True" else 0.0)
                else:
                    feat.append(float(val))
            X_rows.append(feat)

    return np.array(X_rows, dtype=float), np.array(y, dtype=float), feature_names

def rf_analysis(csv_file, target_col="Int(G)", test_size=0.25, random_state=0,
                n_estimators=200, n_repeats=5):

    # Force sklearn-friendly base Python types (important in Sage)
    test_size_py   = float(test_size) if test_size is not None else None
    random_state_py = int(random_state) if random_state is not None else None
    n_estimators_py = int(n_estimators)
    n_repeats_py    = int(n_repeats)

    X, y, feature_names = load_xy_from_csv(csv_file, target_col=target_col, drop_cols=("id",))
    print("File loaded: "+csv_file)

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=test_size_py, random_state=random_state_py
    )

    rf = RandomForestRegressor(
        n_estimators=n_estimators_py,
        random_state=random_state_py,
        n_jobs=-1
    )
    rf.fit(X_train, y_train)

    r2_train = rf.score(X_train, y_train)
    r2_test  = rf.score(X_test, y_test)

    imp = rf.feature_importances_

    perm = permutation_importance(
        rf, X_test, y_test,
        n_repeats=n_repeats_py,
        random_state=random_state_py,
        n_jobs=1
    )

    perm_mean = perm.importances_mean
    perm_std  = perm.importances_std

    print("=== Random Forest results ===")
    print(f"Samples: {len(y)} | Features: {X.shape[1]}")
    print(f"R^2 train: {r2_train:.4f}")
    print(f"R^2 test : {r2_test:.4f}\n")

    print("Top features (impurity importance):")
    order = np.argsort(imp)[::-1]
    for k in order[:15]:
        print(f"  {feature_names[k]:30s}  {imp[k]:.6f}")

    print("\nTop features (permutation importance on test set):")
    order2 = np.argsort(perm_mean)[::-1]
    for k in order2[:15]:
        print(f"  {feature_names[k]:30s}  {perm_mean[k]:.6f}  +/- {perm_std[k]:.6f}")

    return {
        "rf": rf,
        "feature_names": feature_names,
        "r2_train": r2_train,
        "r2_test": r2_test,
        "impurity_importance": imp,
        "perm_mean": perm_mean,
        "perm_std": perm_std,
    }

csv_file = f"C{n}_cubic_graphs.csv"
print(csv_file)
out = rf_analysis(csv_file, target_col="Int(G)", test_size=0.25, random_state=0)
print(out)
︡6a805555-f651-4863-a917-60b5f2bbfd5b︡{"html": "<pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">---------------------------------------------------------------------------</span></span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">ValueError</span>                                Traceback (most recent call last)</span></pre><br/><pre><span style=\"font-family:monospace;\">Cell <span style=\"color: #00aa00\">In[7], line 118</span>\n<span style=\"font-weight: bold; color: #00aa00\">    116</span> csv_file <span style=\"color: #626262\">=</span> <span style=\"color: #af0000\">f</span><span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">C</span><span style=\"font-weight: bold; color: #af5f87\">{</span>n<span style=\"font-weight: bold; color: #af5f87\">}</span><span style=\"color: #af0000\">_cubic_graphs.csv</span><span style=\"color: #af0000\">\"</span>\n<span style=\"font-weight: bold; color: #00aa00\">    117</span> <span style=\"color: #008700\">print</span>(csv_file)\n<span style=\"color: #00aa00\">--&gt; 118</span> out <span style=\"color: #626262\">=</span> <span style=\"background-color: #aa5500\">rf_analysis</span><span style=\"background-color: #aa5500\">(</span><span style=\"background-color: #aa5500\">csv_file</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">target_col</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"color: #af0000; background-color: #aa5500\">\"</span><span style=\"color: #af0000; background-color: #aa5500\">Int(G)</span><span style=\"color: #af0000; background-color: #aa5500\">\"</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">test_size</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"background-color: #aa5500\">RealNumber</span><span style=\"background-color: #aa5500\">(</span><span style=\"color: #af0000; background-color: #aa5500\">'</span><span style=\"color: #af0000; background-color: #aa5500\">0.25</span><span style=\"color: #af0000; background-color: #aa5500\">'</span><span style=\"background-color: #aa5500\">)</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">random_state</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"background-color: #aa5500\">Integer</span><span style=\"background-color: #aa5500\">(</span><span style=\"color: #626262; background-color: #aa5500\">0</span><span style=\"background-color: #aa5500\">)</span><span style=\"background-color: #aa5500\">)</span>\n<span style=\"font-weight: bold; color: #00aa00\">    119</span> <span style=\"color: #008700\">print</span>(out)\n</span></pre><br/><pre><span style=\"font-family:monospace;\">Cell <span style=\"color: #00aa00\">In[7], line 65</span>, in <span style=\"color: #00aaaa\">rf_analysis</span><span style=\"color: #0000aa\">(csv_file, target_col, test_size, random_state, n_estimators, n_repeats)</span>\n<span style=\"font-weight: bold; color: #00aa00\">     62</span> X, y, feature_names <span style=\"color: #626262\">=</span> load_xy_from_csv(csv_file, target_col<span style=\"color: #626262\">=</span>target_col, drop_cols<span style=\"color: #626262\">=</span>(<span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">id</span><span style=\"color: #af0000\">\"</span>,))\n<span style=\"font-weight: bold; color: #00aa00\">     63</span> <span style=\"color: #008700\">print</span>(<span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">File loaded: </span><span style=\"color: #af0000\">\"</span><span style=\"color: #626262\">+</span>csv_file)\n<span style=\"color: #00aa00\">---&gt; 65</span> X_train, X_test, y_train, y_test <span style=\"color: #626262\">=</span> <span style=\"background-color: #aa5500\">train_test_split</span><span style=\"background-color: #aa5500\">(</span>\n<span style=\"font-weight: bold; color: #00aa00\">     66</span> <span style=\"background-color: #aa5500\">    </span><span style=\"background-color: #aa5500\">X</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">y</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">test_size</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"background-color: #aa5500\">test_size_py</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">random_state</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"background-color: #aa5500\">random_state_py</span>\n<span style=\"font-weight: bold; color: #00aa00\">     67</span> <span style=\"background-color: #aa5500\"></span><span style=\"background-color: #aa5500\">)</span>\n<span style=\"font-weight: bold; color: #00aa00\">     69</span> rf <span style=\"color: #626262\">=</span> RandomForestRegressor(\n<span style=\"font-weight: bold; color: #00aa00\">     70</span>     n_estimators<span style=\"color: #626262\">=</span>n_estimators_py,\n<span style=\"font-weight: bold; color: #00aa00\">     71</span>     random_state<span style=\"color: #626262\">=</span>random_state_py,\n<span style=\"font-weight: bold; color: #00aa00\">     72</span>     n_jobs<span style=\"color: #626262\">=</span><span style=\"color: #626262\">-</span>Integer(<span style=\"color: #626262\">1</span>)\n<span style=\"font-weight: bold; color: #00aa00\">     73</span> )\n<span style=\"font-weight: bold; color: #00aa00\">     74</span> rf<span style=\"color: #626262\">.</span>fit(X_train, y_train)\n</span></pre><br/><pre><span style=\"font-family:monospace;\">File <span style=\"color: #00aa00\">/ext/sage/10.7/local/var/lib/sage/venv-python3.12.5/lib/python3.12/site-packages/sklearn/utils/_param_validation.py:218</span>, in <span style=\"color: #00aaaa\">validate_params.&lt;locals&gt;.decorator.&lt;locals&gt;.wrapper</span><span style=\"color: #0000aa\">(*args, **kwargs)</span>\n<span style=\"font-weight: bold; color: #00aa00\">    212</span> <span style=\"font-weight: bold; color: #008700\">try</span>:\n<span style=\"font-weight: bold; color: #00aa00\">    213</span>     <span style=\"font-weight: bold; color: #008700\">with</span> config_context(\n<span style=\"font-weight: bold; color: #00aa00\">    214</span>         skip_parameter_validation<span style=\"color: #626262\">=</span>(\n<span style=\"font-weight: bold; color: #00aa00\">    215</span>             prefer_skip_nested_validation <span style=\"font-weight: bold; color: #af00ff\">or</span> global_skip_validation\n<span style=\"font-weight: bold; color: #00aa00\">    216</span>         )\n<span style=\"font-weight: bold; color: #00aa00\">    217</span>     ):\n<span style=\"color: #00aa00\">--&gt; 218</span>         <span style=\"font-weight: bold; color: #008700\">return</span> <span style=\"background-color: #aa5500\">func</span><span style=\"background-color: #aa5500\">(</span><span style=\"color: #626262; background-color: #aa5500\">*</span><span style=\"background-color: #aa5500\">args</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"color: #626262; background-color: #aa5500\">*</span><span style=\"color: #626262; background-color: #aa5500\">*</span><span style=\"background-color: #aa5500\">kwargs</span><span style=\"background-color: #aa5500\">)</span>\n<span style=\"font-weight: bold; color: #00aa00\">    219</span> <span style=\"font-weight: bold; color: #008700\">except</span> InvalidParameterError <span style=\"font-weight: bold; color: #008700\">as</span> e:\n<span style=\"font-weight: bold; color: #00aa00\">    220</span>     <span style=\"font-style: italic; color: #5f8787\"># When the function is just a wrapper around an estimator, we allow</span>\n<span style=\"font-weight: bold; color: #00aa00\">    221</span>     <span style=\"font-style: italic; color: #5f8787\"># the function to delegate validation to the estimator, but we replace</span>\n<span style=\"font-weight: bold; color: #00aa00\">    222</span>     <span style=\"font-style: italic; color: #5f8787\"># the name of the estimator by the name of the function in the error</span>\n<span style=\"font-weight: bold; color: #00aa00\">    223</span>     <span style=\"font-style: italic; color: #5f8787\"># message to avoid confusion.</span>\n<span style=\"font-weight: bold; color: #00aa00\">    224</span>     msg <span style=\"color: #626262\">=</span> re<span style=\"color: #626262\">.</span>sub(\n<span style=\"font-weight: bold; color: #00aa00\">    225</span>         <span style=\"color: #af0000\">r</span><span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">parameter of </span><span style=\"color: #af0000\">\\</span><span style=\"color: #af0000\">w+ must be</span><span style=\"color: #af0000\">\"</span>,\n<span style=\"font-weight: bold; color: #00aa00\">    226</span>         <span style=\"color: #af0000\">f</span><span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">parameter of </span><span style=\"font-weight: bold; color: #af5f87\">{</span>func<span style=\"color: #626262\">.</span><span style=\"color: #000087\">__qualname__</span><span style=\"font-weight: bold; color: #af5f87\">}</span><span style=\"color: #af0000\"> must be</span><span style=\"color: #af0000\">\"</span>,\n<span style=\"font-weight: bold; color: #00aa00\">    227</span>         <span style=\"color: #008700\">str</span>(e),\n<span style=\"font-weight: bold; color: #00aa00\">    228</span>     )\n</span></pre><br/><pre><span style=\"font-family:monospace;\">File <span style=\"color: #00aa00\">/ext/sage/10.7/local/var/lib/sage/venv-python3.12.5/lib/python3.12/site-packages/sklearn/model_selection/_split.py:2919</span>, in <span style=\"color: #00aaaa\">train_test_split</span><span style=\"color: #0000aa\">(test_size, train_size, random_state, shuffle, stratify, *arrays)</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2916</span> arrays <span style=\"color: #626262\">=</span> indexable(<span style=\"color: #626262\">*</span>arrays)\n<span style=\"font-weight: bold; color: #00aa00\">   2918</span> n_samples <span style=\"color: #626262\">=</span> _num_samples(arrays[<span style=\"color: #626262\">0</span>])\n<span style=\"color: #00aa00\">-&gt; 2919</span> n_train, n_test <span style=\"color: #626262\">=</span> <span style=\"background-color: #aa5500\">_validate_shuffle_split</span><span style=\"background-color: #aa5500\">(</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2920</span> <span style=\"background-color: #aa5500\">    </span><span style=\"background-color: #aa5500\">n_samples</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">test_size</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">train_size</span><span style=\"background-color: #aa5500\">,</span><span style=\"background-color: #aa5500\"> </span><span style=\"background-color: #aa5500\">default_test_size</span><span style=\"color: #626262; background-color: #aa5500\">=</span><span style=\"color: #626262; background-color: #aa5500\">0.25</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2921</span> <span style=\"background-color: #aa5500\"></span><span style=\"background-color: #aa5500\">)</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2923</span> <span style=\"font-weight: bold; color: #008700\">if</span> shuffle <span style=\"font-weight: bold; color: #af00ff\">is</span> <span style=\"font-weight: bold; color: #008700\">False</span>:\n<span style=\"font-weight: bold; color: #00aa00\">   2924</span>     <span style=\"font-weight: bold; color: #008700\">if</span> stratify <span style=\"font-weight: bold; color: #af00ff\">is</span> <span style=\"font-weight: bold; color: #af00ff\">not</span> <span style=\"font-weight: bold; color: #008700\">None</span>:\n</span></pre><br/><pre><span style=\"font-family:monospace;\">File <span style=\"color: #00aa00\">/ext/sage/10.7/local/var/lib/sage/venv-python3.12.5/lib/python3.12/site-packages/sklearn/model_selection/_split.py:2499</span>, in <span style=\"color: #00aaaa\">_validate_shuffle_split</span><span style=\"color: #0000aa\">(n_samples, test_size, train_size, default_test_size)</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2496</span> n_train, n_test <span style=\"color: #626262\">=</span> <span style=\"color: #008700\">int</span>(n_train), <span style=\"color: #008700\">int</span>(n_test)\n<span style=\"font-weight: bold; color: #00aa00\">   2498</span> <span style=\"font-weight: bold; color: #008700\">if</span> n_train <span style=\"color: #626262\">==</span> <span style=\"color: #626262\">0</span>:\n<span style=\"color: #00aa00\">-&gt; 2499</span>     <span style=\"font-weight: bold; color: #008700\">raise</span> <span style=\"font-weight: bold; color: #d75f5f\">ValueError</span>(\n<span style=\"font-weight: bold; color: #00aa00\">   2500</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">With n_samples=</span><span style=\"font-weight: bold; color: #af5f87\">{}</span><span style=\"color: #af0000\">, test_size=</span><span style=\"font-weight: bold; color: #af5f87\">{}</span><span style=\"color: #af0000\"> and train_size=</span><span style=\"font-weight: bold; color: #af5f87\">{}</span><span style=\"color: #af0000\">, the </span><span style=\"color: #af0000\">\"</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2501</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">resulting train set will be empty. Adjust any of the </span><span style=\"color: #af0000\">\"</span>\n<span style=\"font-weight: bold; color: #00aa00\">   2502</span>         <span style=\"color: #af0000\">\"</span><span style=\"color: #af0000\">aforementioned parameters.</span><span style=\"color: #af0000\">\"</span><span style=\"color: #626262\">.</span>format(n_samples, test_size, train_size)\n<span style=\"font-weight: bold; color: #00aa00\">   2503</span>     )\n<span style=\"font-weight: bold; color: #00aa00\">   2505</span> <span style=\"font-weight: bold; color: #008700\">return</span> n_train, n_test\n</span></pre><br/><pre><span style=\"font-family:monospace;\"><span style=\"color: #aa0000\">ValueError</span>: With n_samples=1, test_size=0.25 and train_size=None, the resulting train set will be empty. Adjust any of the aforementioned parameters.</span></pre>", "done": true}︡
︠cb86ea63-e247-4716-a77e-12c95f9795c2︠
# Leakage-free Random Forest analysis for Int(G) (Sage-friendly)
# - removes "Wiener(G)" and "Int(G)-Wiener(G)" from features by default
# - also supports predicting the residual Int(G)-Wiener(G) as a separate target

import os
# (recommended) limit native threading to avoid kernel crashes
os.environ["OMP_NUM_THREADS"] = "1"
os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["MKL_NUM_THREADS"] = "1"
os.environ["VECLIB_MAXIMUM_THREADS"] = "1"
os.environ["NUMEXPR_NUM_THREADS"] = "1"

import csv
import numpy as np

from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
from sklearn.inspection import permutation_importance


def load_xy_from_csv(
    filename,
    target_col="Int(G)",
    drop_cols=("id",),
    drop_feature_cols=(),
):
    """
    Load CSV -> (X, y, feature_names)

    - target_col: column to predict
    - drop_cols: columns never used (e.g. id)
    - drop_feature_cols: columns explicitly excluded from FEATURES (e.g. leakage)
    """
    with open(filename, newline="") as f:
        reader = csv.DictReader(f)
        cols = reader.fieldnames
        if cols is None:
            raise ValueError("CSV has no header row.")
        if target_col not in cols:
            raise KeyError(f"Target column '{target_col}' not found. Available: {cols}")

        drop_cols = set(drop_cols)
        drop_feature_cols = set(drop_feature_cols)

        feature_names = [
            c for c in cols
            if (c != target_col) and (c not in drop_cols) and (c not in drop_feature_cols)
        ]

        X_rows, y = [], []
        for row in reader:
            # target
            y.append(float(row[target_col]))

            # features
            feat = []
            for c in feature_names:
                val = row[c]
                if val in ("True", "False"):
                    feat.append(1.0 if val == "True" else 0.0)
                else:
                    # handle Sage "Infinity" if it ever appears
                    if val in ("+Infinity", "Infinity", "inf", "Inf"):
                        feat.append(float("inf"))
                    else:
                        feat.append(float(val))
            X_rows.append(feat)

    X = np.array(X_rows, dtype=float)
    y = np.array(y, dtype=float)

    # If any inf values exist, you must decide how to handle them.
    # For cubic connected graphs, girth/diameter/etc should be finite.
    if not np.isfinite(X).all():
        raise ValueError("Non-finite values (inf/nan) found in features. Clean your CSV or drop those columns.")

    return X, y, feature_names


def rf_analysis_no_leakage(
    csv_file,
    target_col="Int(G)",
    leakage_cols=("Wiener(G)", "Int(G)-Wiener(G)"),
    test_size=0.25,
    random_state=0,
    n_estimators=300,
    n_repeats=10,
):
    """
    Random Forest regression with leakage columns removed from features.

    Returns a dict with model + importances.
    """
    # Force sklearn-friendly base Python types (important in Sage)
    test_size_py = float(test_size) if test_size is not None else None
    rs_py = int(random_state) if random_state is not None else None

    X, y, feature_names = load_xy_from_csv(
        csv_file,
        target_col=target_col,
        drop_cols=("id",),
        drop_feature_cols=leakage_cols,   # <-- leakage removed here
    )

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=test_size_py, random_state=rs_py
    )

    # n_jobs=1 is safest in Sage/Jupyter
    rf = RandomForestRegressor(
        n_estimators=int(n_estimators),
        random_state=rs_py,
        n_jobs=1,
    )
    rf.fit(X_train, y_train)

    r2_train = rf.score(X_train, y_train)
    r2_test  = rf.score(X_test, y_test)

    # Permutation importance (most meaningful)
    perm = permutation_importance(
        rf, X_test, y_test,
        n_repeats=int(n_repeats),
        random_state=rs_py,
        n_jobs=1
    )
    perm_mean = perm.importances_mean
    perm_std  = perm.importances_std

    # Impurity-based importance (can be biased, still useful)
    imp = rf.feature_importances_

    print("=== Random Forest (LEAKAGE REMOVED) ===")
    print(f"File: {csv_file}")
    print(f"Target: {target_col}")
    print(f"Removed leakage cols from features: {list(leakage_cols)}")
    print(f"Samples: {len(y)} | Features used: {len(feature_names)}")
    print(f"R^2 train: {r2_train:.4f}")
    print(f"R^2 test : {r2_test:.4f}\n")

    order_imp = np.argsort(imp)[::-1]
    print("Top features (impurity importance):")
    for k in order_imp[:15]:
        print(f"  {feature_names[k]:30s}  {imp[k]:.6f}")

    order_perm = np.argsort(perm_mean)[::-1]
    print("\nTop features (permutation importance on test set):")
    for k in order_perm[:15]:
        print(f"  {feature_names[k]:30s}  {perm_mean[k]:.6f}  +/- {perm_std[k]:.6f}")

    return {
        "rf": rf,
        "feature_names": feature_names,
        "r2_train": r2_train,
        "r2_test": r2_test,
        "impurity_importance": imp,
        "perm_mean": perm_mean,
        "perm_std": perm_std,
    }


# -----------------------------
# USAGE EXAMPLES
# -----------------------------

n = 18
csv_file = f"C{n}_cubic_graphs.csv"

# A) Predict Int(G) using ONLY non-leakage properties
out_int = rf_analysis_no_leakage(
    csv_file,
    target_col="Int(G)",
    leakage_cols=("Wiener(G)", "Int(G)-Wiener(G)"),
    test_size=0.25,
    random_state=0,
    n_estimators=300,
    n_repeats=10
)

# B) (Recommended) Predict the "extra geodesic mass" Int(G)-Wiener(G)
#    using classical invariants (this is often more interesting scientifically)
out_extra = rf_analysis_no_leakage(
    csv_file,
    target_col="Int(G)-Wiener(G)",
    leakage_cols=("Int(G)", "Wiener(G)"),  # remove parts that trivially reconstruct the target
    test_size=0.25,
    random_state=0,
    n_estimators=300,
    n_repeats=10
)
︡e0058a72-65bb-47ab-90cd-4293bdfba64b︡{"html": "<pre><span style=\"font-family:monospace;\">=== Random Forest (LEAKAGE REMOVED) ===\nFile: C18_cubic_graphs.csv\nTarget: Int(G)\nRemoved leakage cols from features: ['Wiener(G)', 'Int(G)-Wiener(G)']\nSamples: 41044 | Features used: 11\nR^2 train: 0.6213\nR^2 test : 0.6081\n\nTop features (impurity importance):\n  diameter                        0.857703\n  bipartite                       0.065108\n  automorphism_group_order        0.054679\n  girth                           0.007470\n  planar                          0.006273\n  chromatic_index                 0.003070\n  edge_connectivity               0.002290\n  vertex_connectivity             0.002250\n  bridgeless                      0.001156\n  m                               0.000000\n  n                               0.000000\n\nTop features (permutation importance on test set):\n  diameter                        1.015000  +/- 0.020255\n  automorphism_group_order        0.088771  +/- 0.002177\n  bipartite                       0.058971  +/- 0.001697\n  girth                           0.013316  +/- 0.001552\n  planar                          0.008093  +/- 0.001308\n  chromatic_index                 0.005339  +/- 0.001017\n  vertex_connectivity             0.004653  +/- 0.000798\n  edge_connectivity               0.004502  +/- 0.000835\n  bridgeless                      0.000268  +/- 0.000106\n  m                               0.000000  +/- 0.000000\n  n                               0.000000  +/- 0.000000\n=== Random Forest (LEAKAGE REMOVED) ===\nFile: C18_cubic_graphs.csv\nTarget: Int(G)-Wiener(G)\nRemoved leakage cols from features: ['Int(G)', 'Wiener(G)']\nSamples: 41044 | Features used: 11\nR^2 train: 0.2186\nR^2 test : 0.1855\n\nTop features (impurity importance):\n  bipartite                       0.454885\n  diameter                        0.200657\n  girth                           0.113231\n  automorphism_group_order        0.101748\n  vertex_connectivity             0.030666\n  edge_connectivity               0.030615\n  chromatic_index                 0.030188\n  planar                          0.029512\n  bridgeless                      0.008499\n  m                               0.000000\n  n                               0.000000\n\nTop features (permutation importance on test set):\n  diameter                        0.434214  +/- 0.013392\n  bipartite                       0.148441  +/- 0.004226\n  girth                           0.078888  +/- 0.003428\n  automorphism_group_order        0.063964  +/- 0.002363\n  vertex_connectivity             0.037107  +/- 0.001961\n  edge_connectivity               0.035433  +/- 0.001925\n  chromatic_index                 0.032503  +/- 0.002019\n  planar                          0.017998  +/- 0.002391\n  bridgeless                      0.004808  +/- 0.000843\n  m                               0.000000  +/- 0.000000\n  n                               0.000000  +/- 0.000000\n</span></pre>", "done": true}︡
︠4df87ea3-2eaf-4b00-8c0b-aee157d0ed0f︠
import sklearn
print(sklearn.__version__)

from sklearn import datasets
iris = datasets.load_iris()
print(iris.data.shape)
︡7ea167c1-e97d-49cf-8931-566a2dca6ee1︡{"html": "<pre><span style=\"font-family:monospace;\">1.8.0\n(150, 4)\n</span></pre>", "done": true}︡
︠55d9bb38-b527-4c8e-ae27-2e3228d8b274︠
# Combined (multi-n) leakage-free analysis for Int(G) from CSVs:
#   files: C{n}_cubic_graphs.csv for even n in [nMin, nMax]
# Runs RandomForest with:
#   - leakage columns removed from FEATURES
#   - optional normalization of target to reduce size-dominance
#   - option to test on an unseen n (recommended)

import os
# Prevent kernel crashes from OpenMP/BLAS oversubscription (set BEFORE numpy/sklearn import)
os.environ["OMP_NUM_THREADS"] = "1"
os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["MKL_NUM_THREADS"] = "1"
os.environ["VECLIB_MAXIMUM_THREADS"] = "1"
os.environ["NUMEXPR_NUM_THREADS"] = "1"

import csv
import math
import numpy as np

from sklearn.ensemble import RandomForestRegressor
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split

# -----------------------------
# User settings
# -----------------------------
nMin = 6
nMax = 18

# Choose ONE target mode:
TARGET_COL = "Int(G)"          # raw target from CSV
NORMALIZE_TARGET = True        # if True: predict Int(G)/C(n,2) instead of Int(G)

# Leakage removal (for predicting Int(G) fairly)
LEAKAGE_COLS = ("Wiener(G)", "Int(G)-Wiener(G)")

# Split mode:
TEST_ON_UNSEEN_N = True        # recommended: hold out one n completely
HELD_OUT_N = nMax              # which n to hold out if TEST_ON_UNSEEN_N=True

# RF parameters (safe in notebooks)
N_ESTIMATORS = 300
N_REPEATS_PI = 10
RANDOM_STATE = 0


# -----------------------------
# Helpers
# -----------------------------
def choose2(n: int) -> int:
    return n * (n - 1) // 2

def file_for_n(n: int) -> str:
    return f"C{n}_cubic_graphs.csv"

def read_rows_with_n(filename: str, n_value: int):
    """Read CSV rows and add an explicit 'n_from_filename'."""
    with open(filename, newline="") as f:
        reader = csv.DictReader(f)
        if reader.fieldnames is None:
            raise ValueError(f"{filename}: missing header row")
        rows = []
        for r in reader:
            r["n_from_filename"] = str(n_value)
            rows.append(r)
        return reader.fieldnames + ["n_from_filename"], rows

def load_combined_data(nMin: int, nMax: int):
    """
    Loads all available C{n}_cubic_graphs.csv (even n).
    Returns (all_rows, all_columns).
    """
    all_rows = []
    all_cols = None

    for n in range(nMin, nMax + 1, 2):
        fn = file_for_n(n)
        if not os.path.exists(fn):
            print(f"[skip] missing file: {fn}")
            continue

        cols, rows = read_rows_with_n(fn, n)
        print(f"[load] {fn}: {len(rows)} rows")

        # Ensure consistent columns across files
        if all_cols is None:
            all_cols = cols
        else:
            # Require same base columns (order can differ; DictReader uses names)
            missing = set(all_cols) - set(cols)
            extra = set(cols) - set(all_cols)
            if missing or extra:
                raise ValueError(
                    f"Column mismatch in {fn}.\nMissing: {missing}\nExtra: {extra}"
                )

        all_rows.extend(rows)

    if all_cols is None:
        raise ValueError("No input files were found/loaded.")

    return all_rows, all_cols

def build_Xy(rows, target_col, leakage_cols, normalize_target=True):
    """
    Build X,y from dict rows:
      - target is Int(G) (raw) or Int(G)/C(n,2) if normalize_target
      - features exclude leakage cols and 'id' (position is index)
      - we include 'n_from_filename' as a feature (important for combined analysis)
    """
    drop_cols = {"id"}  # drop id if present
    leakage_cols = set(leakage_cols)

    # Determine available columns from first row
    cols = list(rows[0].keys())
    if target_col not in cols:
        raise KeyError(f"Target column '{target_col}' not found. Available: {cols}")

    # Feature set
    feature_names = []
    for c in cols:
        if c == target_col:
            continue
        if c in drop_cols:
            continue
        if c in leakage_cols:
            continue
        # Always keep n_from_filename
        feature_names.append(c)

    X = []
    y = []

    for r in rows:
        n_val = int(r["n_from_filename"])
        # target
        t = float(r[target_col])
        if normalize_target:
            t = t / float(choose2(n_val))
        y.append(t)

        # features
        feat = []
        for c in feature_names:
            v = r[c]
            if v in ("True", "False"):
                feat.append(1.0 if v == "True" else 0.0)
            else:
                if v in ("+Infinity", "Infinity", "inf", "Inf", "nan", "NaN", ""):
                    raise ValueError(f"Non-finite value in column '{c}': {v}")
                feat.append(float(v))
        X.append(feat)

    X = np.array(X, dtype=float)
    y = np.array(y, dtype=float)

    return X, y, feature_names

def print_top_importances(feature_names, values, std=None, topk=15, title=""):
    order = np.argsort(values)[::-1]
    if title:
        print(title)
    for k in order[:topk]:
        if std is None:
            print(f"  {feature_names[k]:30s} {values[k]:.6f}")
        else:
            print(f"  {feature_names[k]:30s} {values[k]:.6f} +/- {std[k]:.6f}")


# -----------------------------
# Main: load, split, train, report
# -----------------------------
rows, cols = load_combined_data(nMin, nMax)
X, y, feature_names = build_Xy(
    rows,
    target_col=TARGET_COL,
    leakage_cols=LEAKAGE_COLS,
    normalize_target=NORMALIZE_TARGET
)

# Choose split
rs = int(RANDOM_STATE)

if TEST_ON_UNSEEN_N:
    # Hold out all graphs with n_from_filename == HELD_OUT_N
    n_feat_idx = feature_names.index("n_from_filename")
    n_values = X[:, n_feat_idx].astype(int)

    test_mask = (n_values == int(HELD_OUT_N))
    train_mask = ~test_mask

    X_train, y_train = X[train_mask], y[train_mask]
    X_test, y_test   = X[test_mask],  y[test_mask]

    print(f"\n=== Split: train on n in [{nMin},{nMax}]\\{{{HELD_OUT_N}}}, test on n={HELD_OUT_N} ===")
else:
    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.25, random_state=rs
    )
    print("\n=== Split: random 75/25 ===")

print(f"Samples total: {len(y)} | train: {len(y_train)} | test: {len(y_test)}")
print(f"Features used: {len(feature_names)}")
print(f"Target: {TARGET_COL} {'(normalized by C(n,2))' if NORMALIZE_TARGET else '(raw)'}")
print(f"Leakage removed from features: {list(LEAKAGE_COLS)}\n")

# Train RF (safe settings: n_jobs=1)
rf = RandomForestRegressor(
    n_estimators=int(N_ESTIMATORS),
    random_state=rs,
    n_jobs=1
)
rf.fit(X_train, y_train)

r2_train = rf.score(X_train, y_train)
r2_test  = rf.score(X_test, y_test)

print("=== Random Forest (combined n, leakage removed) ===")
print(f"R^2 train: {r2_train:.4f}")
print(f"R^2 test : {r2_test:.4f}\n")

# Importances
imp = rf.feature_importances_
print_top_importances(feature_names, imp, title="Top features (impurity importance):")

perm = permutation_importance(
    rf, X_test, y_test,
    n_repeats=int(N_REPEATS_PI),
    random_state=rs,
    n_jobs=1
)
print()
print_top_importances(feature_names, perm.importances_mean, perm.importances_std,
                      title="Top features (permutation importance on test set):")

# Optional: quick sanity check about the n feature
if "n_from_filename" in feature_names:
    i = feature_names.index("n_from_filename")
    print(f"\nPermutation importance of n_from_filename: {perm.importances_mean[i]:.6f} +/- {perm.importances_std[i]:.6f}")
︡99ba03f6-0155-4ee4-8d8a-858e9eeca545︡{"stdout": "", "done": true}︡
