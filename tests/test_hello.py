from python_ds.hello import hello


def test_hello_default():
    assert hello() == "Hello, world!"


def test_hello_name():
    assert hello("Bob") == "Hello, Bob!"
