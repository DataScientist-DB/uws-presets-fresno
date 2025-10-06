VENV=.venv
PY=$(VENV)/bin/python
PIP=$(VENV)/bin/pip
ARGS?=

setup:
	python3 -m venv $(VENV)
	. $(VENV)/bin/activate; python -m pip install --upgrade pip setuptools wheel
	. $(VENV)/bin/activate; $(PIP) install -r vendor/core/requirements.txt
	. $(VENV)/bin/activate; $(PY) -m playwright install

yelp:
	. $(VENV)/bin/activate; $(PY) vendor/core/main.py --adapter yelp_nextdata --config config/presets/yelp.fresno.dentists.20km.yaml $(ARGS)

indeed:
	. $(VENV)/bin/activate; $(PY) vendor/core/main.py --adapter indeed --config config/presets/indeed.fresno.edu.20km.yaml $(ARGS)

yelp_sanjose:
	. $(VENV)/bin/activate; $(PY) vendor/core/main.py --adapter yelp_nextdata --config config/presets/yelp.sanjose.dentists.20km.yaml $(ARGS)

export-json:
	. $(VENV)/bin/activate; $(PY) scripts/export_json.py

all:
	$(MAKE) yelp ARGS="$(ARGS)"
	$(MAKE) indeed ARGS="$(ARGS)"
	$(MAKE) yelp_sanjose ARGS="$(ARGS)"

.PHONY: setup yelp indeed yelp_sanjose export-json all
