# vision-ds (template)

A minimal Python template with:
- uv (env + deps)
- pytest
- lefthook (local hooks)
- DevContainer support

## Local (no DevContainer)

Install uv, then:

```bash
uv sync --extra dev
lefthook install
pytest
```



## How to use this template

### Install nbstripout (referenced in .gitattributes):
This repo expects `nbstripout` to be installed and registered as a Git filter.

```bash
pip install nbstripout

git config --global filter.nbstripout.clean "nbstripout --strip-output"
git config --global filter.nbstripout.smudge "cat"
git config --global filter.nbstripout.required true
```

You can also run the scripts/setup-git-filters.sh script to perform the "git config" statements

From the repo root:

```bash
git init
uv sync --extra dev
lefthook install
pytes
```


