#!/usr/bin/env python3
# seo_check.py
# Source: https://support.tools/hugo-blog-precommit-config/
# Date: Sep 15, 2025 (last updated by the source)

import frontmatter
import sys

def check_seo(file_path):
    post = frontmatter.load(file_path)
    checks = {
        'title_length': 20 <= len(post.metadata.get('title', '')) <= 60,
        'description_length': 50 <= len(post.metadata.get('description', '')) <= 160,
        'has_tags': bool(post.metadata.get('tags', [])),
        'has_categories': bool(post.metadata.get('categories', []))
    }

    failed = [k for k, v in checks.items() if not v]
    if failed:
        print(f"SEO checks failed: {', '.join(failed)}")
        return 1
    return 0

if __name__ == "__main__":
    sys.exit(check_seo(sys.argv[1]))
