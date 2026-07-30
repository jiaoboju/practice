count=0
while true; do
	((count++))

	./test_script.sh > out.log 2> err.log

	if [[ $? -ne 0 ]]; then
		echo "脚本在运行到第$count 次时失败了"
		echo "标准输出在out.log中"
		echo "错误脚本在err.log中"
		break
	fi
	
	if ((count % 100 == 0)) ;then
		echo "已运行$count 次"
	fi
done			
