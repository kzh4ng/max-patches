import os, unittest
from dsp import HERE
from layoutchecks import LayoutChecks

class Layout(LayoutChecks, unittest.TestCase):
    root = os.path.join(HERE, "..")
    name = "undertow"
