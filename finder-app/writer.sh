if [ $# -ne 2 ]
  then
    echo "Not enough arguments supplied"
    exit 1
fi
mkdir -p $(dirname "$1")
touch "$1"
echo "$2" >>"$1"