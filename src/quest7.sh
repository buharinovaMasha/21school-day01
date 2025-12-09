#!/bin/bash
# Quest 7 — Git branches and merges

# 1. Work must be on develop — ensure it exists and switch to it
git checkout develop

# 2. Create key-branch from develop
git checkout -b key-branch

# 3. Create main-2.key (copy of main.key)
cp ai_help/main.key ai_help/main-2.key
git add ai_help/main-2.key
git commit -m "key-branch: added main-2.key"

# 4. Create feature/3-key from key-branch
git checkout -b feature/3-key

# 5. Create main-3.key
cp ai_help/main.key ai_help/main-3.key
git add ai_help/main-3.key
git commit -m "feature/3-key: added main-3.key"

# 6. Merge feature/3-key into key-branch
git checkout key-branch
git merge feature/3-key

# 7. Create release/1.0 from develop
git checkout develop
git checkout -b release/1.0

# 8. Merge key-branch → develop
git checkout develop
git merge key-branch

# 9. Merge develop → release/1.0
git checkout release/1.0
git merge develop
