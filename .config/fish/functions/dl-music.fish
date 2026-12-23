function dl-song
	set fname $(yt-dlp -x --audio-format mp3 "$argv[1]" -O "after_move:filepath" --no-simulate; set yt_dlp_exit_code $status)
	if [ $yt_dlp_exit_code = 0 ];
		echo "successfully downloaded: " $fname
		shaz-info "$fname"
	else
		echo "failed to download: " $fname
	end
	return $yt_dlp_exit_code
end

function dl-music -d 'dowload music from youtube'
	set music_dl_queue "$HOME/.cache/dl-queue-music.csv"
	argparse 'q/queue' '/continue' -- $argv
	if set -ql _flag_queue[1]
		echo "$argv[1]" | IFS='&' read url list rest
		if [ -z list ]
			echo "$PWD;$url" >> $music_dl_queue
			return
		end
		if echo rest | grep "start_radio"
			echo "$PWD;$argv[1]" >> $music_dl_queue
			return
		end
		for url in (yt-dlp --print "%(webpage_url)s" "$argv[1]")
			echo "$PWD;$url" >> $music_dl_queue
		end
	else if set -ql _flag_continue[1]
		if [ ! -f "$music_dl_queue" ]
			echo "queue does not exist"
			return
		end
		set return_wd "$PWD"
		while [ -s "$music_dl_queue" ]
			set next_line (head -n 1 "$music_dl_queue")

			echo "$next_line" | IFS=";" read directory link
			cd "$directory"
			if dl-song "$link"
				tail -n +2 "$music_dl_queue" > "$music_dl_queue"".2"
				mv "$music_dl_queue"".2" "$music_dl_queue"
			else
				echo "Error detected. Stopping."
			end
		end
		cd "$return_wd"
	else
		echo "$argv[1]" | IFS='&' read url rest
		dl-song "$url"
	end
end
