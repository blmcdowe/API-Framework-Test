import sys
import pytest

def main():
    test_path = "tests"
    pytest_args = [test_path, "-v", "--maxfail=1", "--disable-warnings"]

    exit_code = pytest.main(pytest_args)

    sys.exit(exit_code)

if __name__ == "__main__":
    main()
