Use ipepresenter to present pdf slides. (very nice)

## common issues

When matplotlib (mpl) is used to generate visualisations for latex slides, an issue with type 3 fonts might arise.
This can be fixed by telling mpl to use type 42 (TrueType) fonts.

```python
import matplotlib as mpl
mpl.rcParams['pdf.fonttype'] = 42
mpl.rcParams['ps.fonttype'] = 42
```
