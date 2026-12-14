import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))

from teste_dvwa import extract_login_form, read_lines


class DvwaTest(unittest.TestCase):
    def test_extract_login_form(self):
        html = """
        <form action="login.php" method="post">
          <input type="hidden" name="user_token" value="abc123">
        </form>
        """
        action, token = extract_login_form(html)
        self.assertEqual(action, "login.php")
        self.assertEqual(token, "abc123")

    def test_read_lines_ignores_empty_lines(self):
        path = Path(__file__).with_name("tmp-list.txt")
        path.write_text("admin\n\n  \nmsfadmin\n", encoding="utf-8")
        try:
            self.assertEqual(read_lines(path), ["admin", "msfadmin"])
        finally:
            path.unlink()


if __name__ == "__main__":
    unittest.main()
