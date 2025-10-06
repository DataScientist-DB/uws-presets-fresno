import pandas as pd, glob, time, os, sys
files = [f for f in glob.glob("out/*.csv") if os.path.getsize(f)>0]
if not files:
    print("no CSVs in out/"); sys.exit(0)
dfs = [pd.read_csv(f) for f in files]
df = pd.concat(dfs, ignore_index=True)
if 'url' in df.columns:
    df = df.drop_duplicates(subset=['url'])
elif {'title','company','location'}.issubset(df.columns):
    df = df.drop_duplicates(subset=['title','company','location'])
os.makedirs("out", exist_ok=True)
out = f"out/merged_{time.strftime('%Y%m%d_%H%M%S')}.json"
df.to_json(out, orient='records', indent=2)
print(out)
