git checkout -b feat/chapter11

git add *.py
git commit -m "check in sample codes of chapter11"
git push -u origin feat/chapter11

git checkout main
git pull origin main

git branch -d feat/chapter11

git fetch --prune

git branch -a
git branch -r
git branch