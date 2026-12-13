# ml from scratch

famous ml papers + repos, rebuilt from first principles bc reading them isn't enough

**scratch levels** (each folder says which one it's at):
- **0**: pure python / numpy, gradients by hand
- **1**: pytorch tensors + autograd only, no prebuilt layers
- **2**: normal layers are fine, but the paper's main idea is handwritten

| paper / repo | year | area | level | status | folder |
|---|---|---|---|---|---|
| [micrograd](https://github.com/karpathy/micrograd) (karpathy) | 2020 | autograd | 0 | cooking rn | [micrograd](./micrograd) |

**status:** shipped · cooking rn · reading · on the list

## up next
- mlp on mnist (numpy)
- word2vec
- transformer, *attention is all you need* (2017)

## layout

```
ml-from-scratch/
├── <paper>/          one folder per implementation (it's a python package)
│   ├── README.md     notes, results, what tripped me up
│   ├── __init__.py
│   ├── *.py          the actual code
│   ├── tests/
│   └── results/      plots, samples, loss curves
├── shared/           helpers reused across papers
├── _template/        copied when starting a new paper
└── scripts/new.sh    ./scripts/new.sh <name> to start one

folder names use underscores (`mlp_mnist`, not `mlp-mnist`) so they can be imported
```

## run stuff

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest                 # everything
pytest micrograd       # just one
```