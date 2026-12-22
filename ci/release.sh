git checkout main
git pull origin main
git checkout --orphan release

released_url="https://bashbrunch.attaditya.space/pappus"
version_url="$released_url/version"

pushed=$(cat version | head -n 1)
deployed=$(curl -s $version_url | head -n 1)

if [ "$pushed" == "$deployed" ]; then
  echo "Releasing skipped"
  exit 0
fi

rm -rf .gitignore
rm -rf .github
rm -rf ci

find . -type f \
  | sed 's|^\./||' \
  | grep -v '^\.git' \
  | grep -v '^files.txt' \
  | grep -v '^logo.png' \
  | grep -v '^meta/.*' \
  | grep -v '^install/.*' \
  | grep -v '^tests/.*' \
  | grep -v '^ci/.*' \
  | grep -v '^web/.*' \
  >> files.txt

find . -type d \
  | sed 's|^\./||' \
  | grep -v '^\.git' \
  | grep -v '^install.*' \
  | grep -v '^tests.*' \
  | grep -v '^ci.*' \
  | grep -v '^web.*' \
  | grep -v '^\.$*' \
  >> dirs.txt

mkdir meta

mv files.txt meta/files.txt
mv dirs.txt meta/dirs.txt

BIRCH_URL="https://bashbrunch.attaditya.space/birch/install"
curl -fssL $BIRCH_URL | bash -s -- --continue

export BIRCH_ROOT=$HOME/.birch
cd web
bash $BIRCH_ROOT/birch.sh
cd ..

mv web/build/* ./
rm -rf web

git config user.name "Attachment Aditya"
git config user.email "attachment.aditya@gmail.com"

git add .
git commit -m "Release $pushed"
git push origin release --force

