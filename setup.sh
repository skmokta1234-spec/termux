#!/data/data/com.termux/files/usr/bin/bash
# ================================================================
#  EH BANNER — ফুল সেটআপ
#  ব্যবহার:  bash setup.sh
#  নাম ইত্যাদি জিজ্ঞেস করবে, তারপর নিজে সব সেটআপ করে দেবে
# ================================================================

DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
CONF="$DIR/config.conf"

R=$'\033[1;31m'; G=$'\033[1;32m'; W=$'\033[1;37m'; N=$'\033[0m'

clear
echo
echo "${R}  ◈  EH BANNER SETUP  ◈${N}"
echo "${R}  ━━━━━━━━━━━━━━━━━━━━━${N}"
echo

# ── 1) নাম ──
while :; do
  read -r -p "  ${W}আপনার নাম (ইংরেজি অক্ষরে, যেমন RAHIM): ${N}" NAME
  NAME=$(printf '%s' "${NAME^^}" | tr -cd 'A-Z ' | sed 's/^ *//; s/ *$//; s/  */ /g')
  if [[ -z "$NAME" ]]; then
    echo "  ${R}শুধু A-Z অক্ষর দিন, নাম খালি রাখা যাবে না।${N}"
  elif (( ${#NAME} > 20 )); then
    echo "  ${R}নাম সর্বোচ্চ ২০ অক্ষরের হতে পারবে।${N}"
  else
    break
  fi
done
echo "  ${G}ব্যানারে হবে: $NAME${N}"
echo

# ── 2) অপারেটর ──
read -r -p "  ${W}অপারেটর নাম [EH $NAME]: ${N}" OPERATOR
OPERATOR=${OPERATOR:-"EH $NAME"}

# ── 3) Telegram / YouTube ──
read -r -p "  ${W}Telegram ইউজারনেম (না থাকলে Enter): ${N}" TELEGRAM
TELEGRAM=$(printf '%s' "$TELEGRAM" | tr -d ' ')
TELEGRAM=${TELEGRAM##*/}; TELEGRAM=${TELEGRAM#@}

read -r -p "  ${W}YouTube হ্যান্ডেল (না থাকলে Enter): ${N}" YOUTUBE
YOUTUBE=$(printf '%s' "$YOUTUBE" | tr -d ' ')
YOUTUBE=${YOUTUBE##*/}; YOUTUBE=${YOUTUBE#@}

# ── 4) থিম ──
echo
echo "  ${W}থিম বাছাই করুন:${N}"
echo "    1) red    2) green    3) cyan    4) purple"
read -r -p "  ${W}নম্বর [1]: ${N}" T
case "$T" in
  2) THEME=green ;;
  3) THEME=cyan ;;
  4) THEME=purple ;;
  *) THEME=red ;;
esac

# ── 5) config সেভ ──
{
  echo "# setup.sh দিয়ে তৈরি — চাইলে হাতেও এডিট করতে পারেন"
  printf 'NAME=%q\n' "$NAME"
  printf 'OPERATOR=%q\n' "$OPERATOR"
  printf 'TELEGRAM=%q\n' "$TELEGRAM"
  printf 'YOUTUBE=%q\n' "$YOUTUBE"
  printf 'THEME=%q\n' "$THEME"
} > "$CONF"

# ── 6) দরকারি প্যাকেজ ──
echo
if command -v pkg >/dev/null 2>&1; then
  echo "  ${W}দরকারি প্যাকেজ ইনস্টল হচ্ছে...${N}"
  pkg install -y ncurses-utils inetutils figlet >/dev/null 2>&1 \
    || echo "  ${R}কিছু প্যাকেজ ইনস্টল হয়নি (নেট চেক করুন), তবে ব্যানার চলবে।${N}"
fi

# ── 7) অটো-স্টার্ট ──
bash "$DIR/ehbanner.sh" --install

echo
echo "  ${G}✔ সেটআপ শেষ! এখন প্রিভিউ দেখাচ্ছি...${N}"
sleep 1
bash "$DIR/ehbanner.sh"
