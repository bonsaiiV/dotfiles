function printtime --on-event fish_postexec
	set exit_status $status
	if [ $exit_status != 0 ]
		echo -e "finished in $CMD_DURATION ms \033[33mwith status $exit_status"
	else
		echo finished in $CMD_DURATION ms
	end
end
