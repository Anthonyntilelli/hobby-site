#!/usr/bin/env python3
# style_check.py
# Source: https://support.tools/hugo-blog-precommit-config/
# Date: Sep 15, 2025 (last updated by the source)

import re
import sys

def check_style(file_path):
    with open(file_path, 'r') as f:
        content = f.read()

    rules = {
        'no_double_spaces': not re.search(r'[^\n]  +[^\n]', content),
        'proper_headings': all(h.startswith(' ') for h in re.findall(r'^#.*$', content, re.M)),
        'code_block_language': all('```' not in b or re.match(r'```\w+', b)
                                 for b in re.findall(r'```.*?```', content, re.S))
    }

    failed = [k for k, v in rules.items() if not v]
    if failed:
        print(f"Style checks failed: {', '.join(failed)}")
        return 1
    return 0

if __name__ == "__main__":
    sys.exit(check_style(sys.argv[1]))
