if [ $# -ne 2 ]
  then
    echo "Not enough arguments supplied"
    exit 1
fi

if [  ! -d  "$1" ]
  then
    echo "Not directory"
    exit 1
fi

num_of_files=$(grep -c -R  "$2" "$1"  | awk -F ':' '$2 > 0 {sum+=1} END {print sum}')

num_of_lines=$(grep -c -R "$2" "$1" | awk -F ':' '{sum += $2} END {print sum}')
echo "The number of files are $num_of_files and the number of matching lines are $num_of_lines"
exit 0