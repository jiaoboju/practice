path="/a/b/c/d/.txt////"


echo ${path%/}
echo ${path%/*}
echo ${path%%/}
echo ${path%%/*}
