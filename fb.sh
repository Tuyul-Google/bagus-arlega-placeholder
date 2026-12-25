set -e
mkdir -p ~/fb/public
curl -fsSL https://raw.githubusercontent.com/Tuyul-Google/bagus-arlega-placeholder/main/index.html -o ~/fb/public/index.html
printf '{"hosting":{"public":"public"}}' > ~/fb/firebase.json
cd ~/fb
npx -y firebase-tools@latest deploy --only hosting --project bagus-arlega-backup --non-interactive
